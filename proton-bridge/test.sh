#!/usr/bin/env bash
# dpkg-query fails when the package was left unpacked but not configured, which the Dockerfile's
# `dpkg -i ... || true` would hide.
set -euo pipefail
docker run --rm --entrypoint sh "$1" -c '
  set -eu
  test "$(dpkg-query -W -f "\${db:Status-Status}" protonmail-bridge)" = installed
  dpkg-query -W protonmail-bridge
  which bash protonmail-bridge gpg pass dbus-daemon socat'
