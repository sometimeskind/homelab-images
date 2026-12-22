# An etcd snapshot from a Talos node, encrypted and uploaded: talosctl takes the snapshot, age
# encrypts it before it leaves the pod, rclone uploads it. One image because the job is one
# shell pipeline, and the talosctl image itself is scratch (no shell), so it can't host the
# script.
#
# talosctl follows the cluster's Talos release. The EtcdSnapshot API is stable across a minor,
# so the two may drift by one release.
FROM ghcr.io/siderolabs/talosctl:v1.14.8@sha256:b57594815969e7dcd4e3bf59b4da39a23902217fdcc6f0cc1924dac17482883f AS talosctl

FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
RUN apk add --no-cache age rclone ca-certificates
COPY --from=talosctl /talosctl /usr/local/bin/talosctl
# Nothing is written to the image at runtime.
USER 1000:1000
