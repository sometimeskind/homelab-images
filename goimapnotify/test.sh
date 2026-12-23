#!/usr/bin/env bash
set -euo pipefail
docker run --rm --entrypoint sh "$1" -c 'which goimapnotify && curl --version'
