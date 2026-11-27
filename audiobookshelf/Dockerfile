ARG BUILD_FROM=ghcr.io/advplyr/audiobookshelf:2.38.0

# ============================================================================
# Runtime — based on official Audiobookshelf Alpine image
# ============================================================================
FROM ${BUILD_FROM}

USER root

# bash:       required by the with-contenv stub (run.sh shebang).
# python3:    required by the bashio::config stub.
# curl:       required for container healthchecks and download helpers.
RUN apk add --no-cache bash python3 curl

# Stubs for bashio + with-contenv (the upstream image is not built on a
# Home Assistant base image, so neither is available natively).
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN if ! command -v with-contenv >/dev/null 2>&1; then \
      sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub; \
      cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
      chmod +x /usr/bin/with-contenv; \
    fi

ARG BUILD_VERSION=2.38.0-ha1
ARG BUILD_ARCH=amd64

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

# Copy addon entry script
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Persistent data directory. Seeded options.json is only used for local
# (non-HA) smoke test runs — in HA OS supervisor writes /data/options.json.
RUN mkdir -p /data \
    && echo '{"router_base_path":"","allow_iframe":true,"backup_path":"/data/backups","log_level":"info","timezone":""}' > /data/options.json

EXPOSE 13378

WORKDIR /app

ENTRYPOINT ["tini", "--"]
CMD ["/run.sh"]
