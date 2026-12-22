#!/usr/bin/env bash
# The import is the cheapest guard against a vdirsyncer pin that resolves but does not import:
# a missing `google` extra is an ImportError only once the storage is loaded.
set -euo pipefail
docker run --rm "$1" vdirsyncer --version
docker run --rm "$1" python3 -c 'import vdirsyncer.storage.google'
