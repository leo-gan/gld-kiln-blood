#!/usr/bin/env bash
set -euo pipefail
export PATH="${HOME}/.blood:${PATH}"
blood test -k "generator text"
blood test -k "generated"
