ARG BUILD_FROM=ghcr.io/selkies-project/selkies/desktop:2.3.2-ubuntu26.04

# ============================================================================
# Runtime — based on official Selkies Desktop image (Ubuntu 26.04)
# ============================================================================
FROM ${BUILD_FROM}

USER 0

# Ensure python3 is available for bashio_stub.sh
RUN if ! command -v python3 >/dev/null 2>&1; then \
      apt-get update && apt-get install -y --no-install-recommends python3 && \
      rm -rf /var/lib/apt/lists/*; \
    fi

# Stubs for bashio + with-contenv
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub \
    && if [ ! -e /usr/bin/with-contenv ]; then \
         cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
         chmod +x /usr/bin/with-contenv; \
       fi

ARG BUILD_VERSION=2.3.2-ha1
ARG BUILD_ARCH=amd64

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

# Copy add-on entry script
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Seed default options.json for standalone smoke tests (HA OS Supervisor overwrites this)
RUN mkdir -p /data/home \
    && echo '{"basic_auth_user":"ubuntu","password":"changeme","enable_https":true,"mode":"websockets","enable_dual_mode":true,"wayland":false,"timezone":"","disable_dev_shm_usage":true}' > /data/options.json

EXPOSE 8080

ENTRYPOINT ["/run.sh"]
