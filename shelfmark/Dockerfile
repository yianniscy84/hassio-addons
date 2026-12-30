ARG BUILD_FROM=ghcr.io/calibrain/shelfmark:v1.9.1

# ============================================================================
# Runtime — based on official Shelfmark image (Debian Slim / Python 3.14)
# ============================================================================
FROM ${BUILD_FROM}

USER root

# Ensure python3 is on PATH for bashio_stub.sh without needing apt-get
RUN if ! command -v python3 >/dev/null 2>&1 && [ -x /app/.venv/bin/python ]; then \
      ln -sf /app/.venv/bin/python /usr/local/bin/python3; \
    fi

# Stubs for bashio + with-contenv (local / non-HA builds).
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN if ! command -v with-contenv >/dev/null 2>&1; then \
      sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub; \
      cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
      chmod +x /usr/bin/with-contenv; \
    fi

ARG BUILD_VERSION=1.9.1-ha1
ARG BUILD_ARCH=amd64

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

# Copy app entry script
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Persistent data directories + default options.json for standalone smoke runs
RUN mkdir -p /data/config /data/books /data/logs \
    && echo '{"ingest_dir":"/data/books","search_mode":"universal","timezone":"","puid":0,"pgid":0,"api_key":"","use_cf_bypass":true}' > /data/options.json

EXPOSE 8084

ENTRYPOINT ["/usr/bin/dumb-init", "--"]
CMD ["/run.sh"]
