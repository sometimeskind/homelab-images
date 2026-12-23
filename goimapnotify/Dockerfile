FROM golang:1.27-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS builder
RUN apk add --no-cache git
# Pinned to the 2.5.8 tag commit. Upstream tags are "2.5.8" (no v prefix, no /v2 module
# path), so Go cannot resolve them as versions and @latest silently tracks the default
# branch — which is how the 2.5.6 network monitor arrived unannounced. Renovate
# cannot track this; bump by hand: https://gitlab.com/shackra/goimapnotify/-/tags
RUN go install gitlab.com/shackra/goimapnotify/cmd/goimapnotify@7d8181fe3451f91d9ecd7e570c9e06677a555675

FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
RUN apk add --no-cache curl ca-certificates
COPY --from=builder /go/bin/goimapnotify /usr/local/bin/goimapnotify
ENTRYPOINT ["goimapnotify"]
