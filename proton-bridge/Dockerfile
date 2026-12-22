FROM debian:bookworm-slim@sha256:8fc23199a66929a35c183c2592c022cd5a99f07fd512fc0e1b9cee4b7329fe2c

ARG BRIDGE_VERSION=3.27.3

# Single apt layer: install base deps, download Bridge .deb, resolve its deps
# via `apt-get install -f`, then clean up — all while the package index is live.
#
# We run the headless `bridge` binary directly (not the Qt launcher/bridge-gui),
# so no Qt/GL libs are needed. `apt-get install -f` resolves the .deb's deps.
RUN set -eux; \
    apt-get update; \
    # Base tools needed by entrypoint.sh: GPG + pass (credential store) and dbus
    apt-get install -y --no-install-recommends \
        ca-certificates \
        gnupg \
        pass \
        dbus \
        libsecret-1-0 \
        socat \
        wget; \
    # Download the official Bridge .deb
    wget -q -O /tmp/protonmail-bridge.deb \
        "https://github.com/ProtonMail/proton-bridge/releases/download/v${BRIDGE_VERSION}/protonmail-bridge_${BRIDGE_VERSION}-1_amd64.deb"; \
    # Stage the package (will be "unconfigured" due to missing deps — that's expected)
    dpkg -i /tmp/protonmail-bridge.deb || true; \
    # Resolve and install all missing dependencies declared by the .deb
    apt-get install -f -y --no-install-recommends; \
    rm /tmp/protonmail-bridge.deb; \
    rm -rf /var/lib/apt/lists/*

# The image has no /entrypoint.sh: the deployment mounts its own there.
ENTRYPOINT ["/entrypoint.sh"]
