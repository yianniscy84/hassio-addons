ARG BUILD_FROM=makeplane/plane-aio-community:v1.5.1

# ============================================================================
# Runtime — based on official Plane Community AIO image (Alpine)
# ============================================================================
FROM ${BUILD_FROM}

USER root

# Install PostgreSQL 16, Redis, MinIO, and core runtime utilities
RUN apk add --no-cache \
    postgresql16 \
    postgresql16-contrib \
    redis \
    minio \
    bash \
    python3 \
    curl \
    openssl

# Stubs for bashio + with-contenv (local / non-HA builds)
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN if ! command -v with-contenv >/dev/null 2>&1; then \
      sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub; \
      cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
      chmod +x /usr/bin/with-contenv; \
    fi

ARG BUILD_VERSION=1.5.1-ha2
ARG BUILD_ARCH=amd64

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

# PostgreSQL runtime directory
RUN mkdir -p /run/postgresql && chown -R postgres:postgres /run/postgresql

# Copy addon entry script
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Persistent data directory
RUN mkdir -p /data \
    && echo '{"domain_name":"homeassistant.local:8090","port":8090,"database_url":"","redis_url":"","s3_endpoint_url":"","s3_bucket_name":"","s3_access_key":"","s3_secret_key":"","s3_region":"us-east-1","secret_key":"","live_server_secret_key":""}' > /data/options.json

EXPOSE 80

WORKDIR /app

ENTRYPOINT ["/run.sh"]
