ARG BUILD_FROM=lscr.io/linuxserver/obsidian:v1.16.2-ls159

# ============================================================================
# Runtime — based on official LinuxServer.io Obsidian image (Debian Trixie + Selkies)
# ============================================================================
FROM ${BUILD_FROM}

USER root

# Ensure python3 is available for bashio_stub.sh
RUN if ! command -v python3 >/dev/null 2>&1; then \
      apt-get update && apt-get install -y --no-install-recommends python3 && \
      rm -rf /var/lib/apt/lists/*; \
    fi

# Stubs for bashio + with-contenv (the upstream image uses s6-overlay, not HA base)
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub \
    && if [ ! -e /usr/bin/with-contenv ]; then \
         cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
         chmod +x /usr/bin/with-contenv; \
       fi

ARG BUILD_VERSION=1.16.2-ls159-ha1
ARG BUILD_ARCH=amd64

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

# Copy add-on entry script
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Seed default options.json for standalone smoke tests (HA OS Supervisor overwrites this)
RUN mkdir -p /data/config /share/obsidian \
    && echo '{"vault_dir":"/share/obsidian","timezone":"","custom_user":"obsidian","password":"changeme","disable_dev_shm_usage":true}' > /data/options.json

EXPOSE 3000 3001 27124

ENTRYPOINT ["/run.sh"]
