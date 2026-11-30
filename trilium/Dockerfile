ARG BUILD_FROM=triliumnext/trilium:v0.108.0

# ============================================================================
# Runtime — based on the official TriliumNext image
# ============================================================================
FROM ${BUILD_FROM}

# Switch to root for all setup (the upstream entrypoint drops to the `node`
# user, UID/GID 1000, after run.sh has applied the add-on configuration).
USER root

# The upstream image is Alpine-based, so packages come from apk.
# bash:       required by the with-contenv stub (run.sh shebang).
# python3:    required by the bashio::config stub.
# curl:       already shipped upstream, kept explicit for the HEALTHCHECK.
# tzdata:     makes the add-on `timezone` option effective.
RUN apk add --no-cache bash python3 curl tzdata

# Stubs for bashio + with-contenv (the upstream image is not built on a
# Home Assistant base image, so neither is available natively).
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN if ! command -v with-contenv >/dev/null 2>&1; then \
      sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub; \
      cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
      chmod +x /usr/bin/with-contenv; \
    fi

ARG BUILD_VERSION=0.108.0-ha1
ARG BUILD_ARCH=amd64

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

# Copy addon entry script
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Persistent data directory. Kept as an image ENV so run.sh and the upstream
# docker_healthcheck.sh resolve the same location. The seeded options.json is
# only used for local (non-HA) runs — in HA OS the supervisor writes it first.
ENV TRILIUM_DATA_DIR=/data/trilium-data

RUN mkdir -p "${TRILIUM_DATA_DIR}" \
    && echo '{"instance_name":"","timezone":"","log_retention_days":90,"read_only":false,"trusted_reverse_proxy":"","TRILIUM_SECURITY_BACKEND_SCRIPTING_ENABLED":false,"TRILIUM_SECURITY_SQL_CONSOLE_ENABLED":false}' > /data/options.json \
    && chown -R 1000:1000 "${TRILIUM_DATA_DIR}"

EXPOSE 8080

WORKDIR /usr/src/app

# Override the upstream CMD — run.sh applies the add-on configuration and then
# re-enters the upstream start-docker.sh so its ownership fix and privilege
# drop to the `node` user still happen.
ENTRYPOINT ["/run.sh"]
