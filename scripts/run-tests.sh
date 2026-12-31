#!/usr/bin/env bash
set -euo pipefail
export PATH="${HOME}/.blood:${PATH}"
blood test
blood check
