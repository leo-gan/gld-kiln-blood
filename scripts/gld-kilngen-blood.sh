#!/usr/bin/env bash
# Read a JSON Schema file and write Blood structs.
# Usage: scripts/gld-kilngen-blood.sh SCHEMA [-o OUT]
# The library package declares no host capabilities. This script builds a
# one-shot tool package beside a copy of the library so the tool can read
# and write files without changing those capabilities.
set -euo pipefail
export PATH="${HOME}/.blood:${PATH}"

if [[ $# -lt 1 ]]; then
  echo "usage: gld-kilngen-blood.sh SCHEMA [-o OUT]" >&2
  exit 2
fi

root="$(cd "$(dirname "$0")/.." && pwd)"
schema="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
out=""
if [[ $# -ge 3 && "$2" == "-o" ]]; then
  out="$(cd "$(dirname "$3")" && pwd)/$(basename "$3")"
fi

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/kiln" "$work/genapp"
cp "$root"/*.blood "$work/kiln/"
python3 - "$root/package.blood" "$work/kiln/package.blood" << 'PY'
import pathlib, sys
text = pathlib.Path(sys.argv[1]).read_text()
text = text.replace('    toolchain: "0.0.28"\n', '')
pathlib.Path(sys.argv[2]).write_text(text)
PY
cat > "$work/workspace.blood" << 'EOF'
Workspace {
    members: ["kiln", "genapp"]
    toolchain: "0.0.28"
}
EOF
cat > "$work/genapp/package.blood" << 'EOF'
Package {
    name: "genapp"
    deps: [Dep { name: "kiln" }]
    caps: [.Fs, .Stdio, .Env]
}
EOF
cat > "$work/genapp/main.blood" << EOF
namespace genapp

pub fn main() -> u8 needs { std.sys.Fs, std.sys.Stdio } {
    let text = std.sys.Fs.read_text("${schema}") catch { _ => "" }
    if text.len() == 0 {
        std.sys.Stdio.eprintln("gld-kilngen-blood: cannot read schema")
        1
    } else {
        let source = kiln.emit(text) catch { _ => "" }
        if source.len() == 0 {
            std.sys.Stdio.eprintln("gld-kilngen-blood: schema rejected")
            1
        } else {
            std.sys.Stdio.write_out(std.bytes.of_str(source).view_of()) catch { _ => () }
            0
        }
    }
}
EOF

cd "$work"
if [[ -n "$out" ]]; then
  blood run genapp.main > "$out"
else
  blood run genapp.main
fi
