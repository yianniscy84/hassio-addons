ARG BUILD_FROM=alpine:3.21

# ============================================================================
# Runtime: Alpine Linux with official SilverBullet server binary
# ============================================================================
FROM ${BUILD_FROM}

ARG SILVERBULLET_VERSION=3.0.1
ARG BUILD_VERSION=3.0.1-ha1
ARG BUILD_ARCH=amd64

ENV SB_HOSTNAME=0.0.0.0 \
    SB_PORT=3005 \
    SB_INSTALL_KIND=docker \
    HOME=/data

RUN apk add --no-cache \
    bash \
    python3 \
    curl \
    ca-certificates \
    tini \
    git \
    openssh-client \
    unzip \
    tzdata

# Download and extract official SilverBullet server binary
RUN set -eux; \
    ARCH="$(uname -m)"; \
    case "${ARCH}" in \
        x86_64|amd64)   SB_ARCH="linux-x86_64" ;; \
        aarch64|arm64)  SB_ARCH="linux-aarch64" ;; \
        armv7l|armhf)   SB_ARCH="linux-armv7" ;; \
        *) echo "Unsupported architecture: ${ARCH}" >&2; exit 1 ;; \
    esac; \
    curl -fSL -o /tmp/silverbullet.zip \
        "https://github.com/silverbulletmd/silverbullet/releases/download/${SILVERBULLET_VERSION}/silverbullet-server-${SB_ARCH}.zip"; \
    unzip -q /tmp/silverbullet.zip -d /tmp/sb; \
    mv /tmp/sb/silverbullet /usr/local/bin/silverbullet; \
    chmod +x /usr/local/bin/silverbullet; \
    rm -rf /tmp/silverbullet.zip /tmp/sb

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

COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Seed default options.json for local (non-HA) smoke tests.
# In HA OS the supervisor overwrites /data/options.json on start.
RUN mkdir -p /data/space \
    && echo '{"folder":"/data/space","user":"","password":"","read_only":false,"index_page":"index","url_prefix":"","timezone":""}' > /data/options.json

EXPOSE 3005

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["/run.sh"]
