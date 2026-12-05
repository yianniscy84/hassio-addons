ARG BUILD_FROM=crocodilestick/calibre-web-automated:v4.0.8

# ============================================================================
# Runtime — based on official Calibre-Web-Automated Ubuntu Noble image
# ============================================================================
FROM ${BUILD_FROM}

USER root

# Stubs for bashio + with-contenv (the upstream image ships s6-overlay's
# with-contenv, so we also provide a /usr/bin/bashio wrapper when absent).
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub \
    && if ! command -v with-contenv >/dev/null 2>&1; then \
         cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
         chmod +x /usr/bin/with-contenv; \
       fi \
    && if ! command -v bashio >/dev/null 2>&1; then \
         printf '#!/bin/bash\nBASH_ENV=/usr/local/lib/bashio_stub.sh exec bash "$@"\n' > /usr/bin/bashio; \
         chmod +x /usr/bin/bashio; \
       fi

# Relocate upstream /config, /calibre-library, and /cwa-book-ingest references
# to /cwa-paths/* so Docker's upstream VOLUME mountpoints do not shadow /data.
RUN mkdir -p /cwa-paths && python3 - <<'PY'
import os, re

TARGETS = ("/etc/s6-overlay", "/app/calibre-web-automated", "/defaults")
PATTERN = re.compile(
    r'(?<![A-Za-z0-9_./])(/(?:config|calibre-library|cwa-book-ingest))(?=$|[/\s"\':;),}\\])'
)
REPLACEMENTS = {
    "/config": "/cwa-paths/config",
    "/calibre-library": "/cwa-paths/calibre-library",
    "/cwa-book-ingest": "/cwa-paths/cwa-book-ingest",
}

for root_dir in TARGETS:
    if not os.path.isdir(root_dir):
        continue
    for dirpath, _, filenames in os.walk(root_dir):
        for fname in filenames:
            fpath = os.path.join(dirpath, fname)
            if os.path.islink(fpath):
                continue
            try:
                with open(fpath, "rb") as f:
                    raw = f.read()
                if b"\x00" in raw:
                    continue
                text = raw.decode("utf-8")
            except Exception:
                continue
            new_text = PATTERN.sub(lambda m: REPLACEMENTS[m.group(1)], text)
            if new_text != text:
                with open(fpath, "w", encoding="utf-8") as f:
                    f.write(new_text)
PY

ENV CALIBRE_CONFIG_DIR=/cwa-paths/config/.config/calibre

ARG BUILD_VERSION=4.0.8-ha
ARG BUILD_ARCH=amd64

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

# Copy addon entry script
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Persistent data directory & seeded options.json for standalone smoke tests.
# In HA OS, the Supervisor writes /data/options.json before starting.
RUN mkdir -p /data/config /data/calibre-library /data/cwa-book-ingest \
    && echo '{"library_path":"/data/calibre-library","ingest_path":"/data/cwa-book-ingest","timezone":"","puid":1000,"pgid":1000,"network_share_mode":false,"disable_library_automount":false,"hardcover_token":""}' > /data/options.json

EXPOSE 8083

WORKDIR /

ENTRYPOINT ["/run.sh"]
CMD []
