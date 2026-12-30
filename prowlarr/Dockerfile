ARG BUILD_FROM=alpine:3.21

# ============================================================================
# Runtime — Alpine Linux with official Prowlarr linux-musl-core release
# ============================================================================
FROM ${BUILD_FROM}

ARG PROWLARR_VERSION=3.2.1.5871
ARG BUILD_VERSION=3.2.1.5871-ha1
ARG BUILD_ARCH=amd64

ENV XDG_CONFIG_HOME="/data/xdg"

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

# Download and extract official Prowlarr linux-musl-core release
RUN set -eux; \
    ARCH="$(uname -m)"; \
    case "${ARCH}" in \
        x86_64|amd64)  PROWLARR_ARCH="x64" ;; \
        aarch64|arm64) PROWLARR_ARCH="arm64" ;; \
        *) echo "Unsupported architecture: ${ARCH}" >&2; exit 1 ;; \
    esac; \
    curl -fSL -o /tmp/prowlarr.tar.gz \
        "https://github.com/Prowlarr/Prowlarr/releases/download/v${PROWLARR_VERSION}/Prowlarr.master.${PROWLARR_VERSION}.linux-musl-core-${PROWLARR_ARCH}.tar.gz"; \
    mkdir -p /opt/Prowlarr; \
    tar -xzf /tmp/prowlarr.tar.gz --strip-components=1 -C /opt/Prowlarr; \
    rm -rf /tmp/prowlarr.tar.gz /opt/Prowlarr/Prowlarr.Update; \
    printf "UpdateMethod=docker\nBranch=master\nPackageVersion=%s\nPackageAuthor=yianniscy84\n" "${BUILD_VERSION}" > /opt/package_info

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

# Copy addon entry script
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Persistent data directory. Seeded options.json is only used for local
# (non-HA) smoke test runs — in HA OS supervisor writes /data/options.json.
RUN mkdir -p /data/config /data/xdg \
    && echo '{"url_base":"","log_level":"info","timezone":""}' > /data/options.json

EXPOSE 9696

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["/run.sh"]
