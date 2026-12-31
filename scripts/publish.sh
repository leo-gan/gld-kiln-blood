#!/usr/bin/env bash
# Blood has no central registry. A git tag is the package.
set -euo pipefail
version="$(tr -d '[:space:]' < VERSION)"
echo "Install with: blood pkg add github:leo-gan/gld-kiln-blood@v${version}"
