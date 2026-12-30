ARG BUILD_FROM=alpine:3.21

# ============================================================================
# Runtime — Alpine Linux with official Jackett LinuxMusl release
# ============================================================================
FROM ${BUILD_FROM}

ARG JACKETT_VERSION=0.25.350
ARG BUILD_VERSION=0.25.350-ha1
ARG BUILD_ARCH=amd64

ENV XDG_CONFIG_HOME="/data/xdg" \
    HOME="/data"

# Runtime dependencies for .NET musl, SQLite, bashio stub, and tini
RUN apk add --no-cache \
    bash \
    python3 \
    curl \
    ca-certificates \
    tini \
    icu-libs \
    sqlite-libs \
    libgcc \
    libstdc++ \
    tzdata

# Download and extract official Jackett LinuxMusl release
RUN set -eux; \
    ARCH="$(uname -m)"; \
    case "${ARCH}" in \
        x86_64|amd64)  JACKETT_ARCH="LinuxMuslAMDx64" ;; \
        aarch64|arm64) JACKETT_ARCH="LinuxMuslARM64" ;; \
        *) echo "Unsupported architecture: ${ARCH}" >&2; exit 1 ;; \
    esac; \
    curl -fSL -o /tmp/jackett.tar.gz \
        "https://github.com/Jackett/Jackett/releases/download/v${JACKETT_VERSION}/Jackett.Binaries.${JACKETT_ARCH}.tar.gz"; \
    mkdir -p /opt/Jackett; \
    tar -xzf /tmp/jackett.tar.gz --strip-components=1 -C /opt/Jackett; \
    rm -f /tmp/jackett.tar.gz

# Stubs for bashio + with-contenv (the upstream image is not built on a
# Home Assistant base image, so neither is available natively).
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN if ! command -v with-contenv >/dev/null 2>&1; then \
      sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub; \
      cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
      chmod +x /usr/bin/with-contenv; \
    fi

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

# Copy app entry script
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Persistent data directory. Seeded options.json is only used for local
# (non-HA) smoke test runs — in HA OS supervisor writes /data/options.json.
RUN mkdir -p /data/config /data/xdg \
    && echo '{"log_requests":false,"tracing":false,"ignore_ssl_errors":false,"timezone":""}' > /data/options.json

EXPOSE 9117

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["/run.sh"]
