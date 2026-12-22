#!/usr/bin/env bash
set -euo pipefail
docker run --rm "$1" talosctl version --client
docker run --rm "$1" age --version
docker run --rm "$1" rclone version
