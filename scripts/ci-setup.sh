#!/usr/bin/env bash
# Install Blood 0.0.28 on Ubuntu when it is not already on PATH.
set -euo pipefail

add_path() {
  local dir="$1"
  if [[ -n "${GITHUB_PATH:-}" ]]; then
    echo "${dir}" >> "${GITHUB_PATH}"
  fi
  export PATH="${dir}:${PATH}"
}

if command -v blood >/dev/null 2>&1; then
  blood --version
  exit 0
fi

if command -v sudo >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y --no-install-recommends curl ca-certificates tar clang
else
  apt-get update
  apt-get install -y --no-install-recommends curl ca-certificates tar clang
fi

ver=0.0.28
archive="blood-${ver}-linux-x86_64.tar.gz"
url="https://github.com/anomalyco/blood/releases/download/v${ver}/${archive}"
dest="${HOME}/.blood"
rm -rf "${dest}"
mkdir -p "${dest}"
curl -fL --retry 3 "${url}" | tar -xz -C "${dest}"
chmod -R go-w "${dest}"
add_path "${dest}"
blood --version
