# homelab-images

Small container images for a homelab that upstream doesn't publish in the shape it needs. Each
directory is one image, `ghcr.io/sometimeskind/<directory>`, for linux/amd64.

| Image | Holds | Tags |
|-------|-------|------|
| `calendar-sync` | [vdirsyncer](https://github.com/pimutils/vdirsyncer) with its Google extra | `latest`, `sha-<commit>` |
| `etcd-backup` | `talosctl`, `age` and `rclone` | `latest`, `sha-<commit>` |
| `goimapnotify` | [goimapnotify](https://gitlab.com/shackra/goimapnotify) and `curl` | `latest`, `sha-<commit>` |
| `mail-sync` | `mbsync` (isync), `curl` and Python | `latest`, `sha-<commit>` |
| `proton-bridge` | Proton's official Linux build of [Proton Mail Bridge](https://github.com/ProtonMail/proton-bridge), run headless. It has no `/entrypoint.sh`: mount your own | the Bridge version |

They hold no configuration and no credentials. Pin one by digest: `latest` moves. They are made
for one setup and may change without notice.

## Builds

- **A pull request** (`ci.yml`) builds every image and runs its `test.sh`. `Tests` is the check
  `main` requires. `Vulnerability scan` builds each image again and fails on a known, fixable
  HIGH or CRITICAL vulnerability (`trivy.yaml`; accepted ones are in `.trivyignore.yaml`). For
  `proton-bridge` it only warns.
- **A merge** that changes `<image>/` runs that image's own workflow, which builds, tests and
  pushes it. A merge that changes no image builds none, so a change to
  `.github/actions/image/` reaches an image with its next change, or by hand:
  `gh workflow run <image>.yml`.
- **Another Bridge version** than the Dockerfile's:
  `gh workflow run proton-bridge.yml -f bridge_version=<version>`.

To test one locally: `docker build -t <image>:test <image>` and `<image>/test.sh <image>:test`.

## Provenance

Each pushed image has a [build attestation](https://docs.github.com/actions/security-for-github-actions/using-artifact-attestations)
that names the workflow and the commit that built it. To check one:

```sh
gh attestation verify oci://ghcr.io/sometimeskind/<image>@sha256:<digest> \
  --repo sometimeskind/homelab-images \
  --signer-workflow sometimeskind/homelab-images/.github/workflows/<image>.yml \
  --source-ref refs/heads/main
```

## Updates

Renovate opens the pull requests, not Dependabot, because Dependabot can't follow
`BRIDGE_VERSION` in `proton-bridge/Dockerfile`. A new Bridge is labelled `manual-review` and is
never merged automatically. goimapnotify's commit is bumped by hand (its Dockerfile says why).

An image can only be attested because this repository is public, so nothing private goes in it:
no hostnames, addresses, account names or credentials.

## Licence

[MIT](LICENSE), for the files in this repository. The software in the images keeps its own licences.
