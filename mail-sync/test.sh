#!/usr/bin/env bash
set -euo pipefail
docker run --rm "$1" sh -c 'which mbsync && curl --version && python3 --version'
