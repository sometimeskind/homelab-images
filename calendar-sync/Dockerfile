# vdirsyncer, for a two-way CalDAV sync. Kept separate from mail-sync, so the mail image is
# never rebuilt for a calendar change.
#
# python:*-slim rather than mail-sync's alpine: vdirsyncer pulls aiohttp, and glibc wheels are
# the well-trodden path (musl wheels exist but fall back to a source build whenever one is
# missing for a new release).
FROM python:3.15-slim@sha256:614f36057c9e5cc2d5e0f537d9e6986170e27bc010d05aefe969ab3e11da9f5f

COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt \
  && rm /tmp/requirements.txt

# Nothing is written to the image at runtime.
USER 1000:1000
