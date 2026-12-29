FROM golang:1.27-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS builder
RUN apk add --no-cache git
# Pinned to the 2.5.8 tag commit. Upstream tags are "2.5.8" (no v prefix, no /v2 module
# path), so Go cannot resolve them as versions and @latest silently tracks the default
# branch — which is how the 2.5.6 network monitor arrived unannounced. Renovate
# cannot track this; bump by hand: https://gitlab.com/shackra/goimapnotify/-/tags
#
# Built from a module of our own, because `go install <path>@<commit>` takes the library versions
# in upstream's go.mod, and its logrus and x/text have known vulnerabilities (CVE-2025-65637,
# CVE-2026-56851, CVE-2026-56852). Drop a line once upstream has that version or later.
WORKDIR /build
RUN go mod init build \
  && go get \
    gitlab.com/shackra/goimapnotify/cmd/goimapnotify@7d8181fe3451f91d9ecd7e570c9e06677a555675 \
    github.com/sirupsen/logrus@v1.9.3 \
    golang.org/x/text@v0.41.0 \
  && go install gitlab.com/shackra/goimapnotify/cmd/goimapnotify

FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
# The upgrade takes the fixes Alpine published after the base image was built.
RUN apk upgrade --no-cache && apk add --no-cache curl ca-certificates
COPY --from=builder /go/bin/goimapnotify /usr/local/bin/goimapnotify
ENTRYPOINT ["goimapnotify"]
