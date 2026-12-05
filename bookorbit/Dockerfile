ARG BUILD_FROM=ghcr.io/bookorbit/bookorbit:3.11.0

# ============================================================================
# Runtime — based on the official BookOrbit image (Alpine)
# ============================================================================
FROM ${BUILD_FROM}

USER root

# bash + python3: bashio stub and DSN parsing
# postgresql18 + contrib + pgvector: bundled PostgreSQL 18 out-of-the-box DB
# (BookOrbit requires uuid-ossp, pg_trgm, and vector extensions)
RUN apk add --no-cache \
    bash \
    python3 \
    postgresql18 \
    postgresql18-client \
    postgresql18-contrib \
    postgresql-pgvector \
    && command -v initdb >/dev/null \
    && command -v pg_ctl >/dev/null \
    && command -v psql >/dev/null

# Stubs for bashio + with-contenv (local / non-HA builds).
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN if ! command -v with-contenv >/dev/null 2>&1; then \
      sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub; \
      cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
      chmod +x /usr/bin/with-contenv; \
    fi

ARG BUILD_VERSION=3.11.0-ha1
ARG BUILD_ARCH=amd64

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

# Copy app entrypoint
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Persistent data directory + default options.json for standalone runs
RUN mkdir -p /data/books /data/covers /data/book-bucket /tmp \
    && chown -R node:node /data /tmp \
    && echo '{"app_url":"","books_path":"/data/books","database_url":"","setup_bootstrap_token":"","disable_local_auth":false,"log_level":"info"}' > /data/options.json

# PostgreSQL runtime prerequisites
RUN mkdir -p /run/postgresql \
    && chown postgres:postgres /run/postgresql \
    && touch /var/log/postgresql.log \
    && chown postgres:postgres /var/log/postgresql.log

EXPOSE 3000

ENTRYPOINT ["/sbin/tini", "-s", "--"]
CMD ["/run.sh"]
