# An etcd snapshot from a Talos node, encrypted and uploaded: talosctl takes the snapshot, age
# encrypts it before it leaves the pod, rclone uploads it. One image because the job is one
# shell pipeline, and the talosctl image itself is scratch (no shell), so it can't host the
# script.
#
# talosctl follows the cluster's Talos release. The EtcdSnapshot API is stable across a minor,
# so the two may drift by one release.
FROM ghcr.io/siderolabs/talosctl:v1.14.9@sha256:e7059c6a91efeaa29613dc45ce1a0fa48573e74c2fecd4dbfb74606d2af289d9 AS talosctl

FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
RUN apk add --no-cache age rclone ca-certificates
COPY --from=talosctl /talosctl /usr/local/bin/talosctl
# Nothing is written to the image at runtime.
USER 1000:1000
