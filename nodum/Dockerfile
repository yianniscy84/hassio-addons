ARG BUILD_FROM=python:3.14-slim-bookworm
ARG NODUM_VERSION=v3.11.0
ARG BUILD_VERSION=3.11.0-ha1
ARG BUILD_ARCH=amd64

# ============================================================================
# Stage 1: Clone pinned upstream source
# ============================================================================
FROM alpine/git:2.47.2 AS src
ARG NODUM_VERSION
WORKDIR /src
RUN git clone --depth 1 --branch "${NODUM_VERSION}" https://github.com/nodummd/nodum.git .

# ============================================================================
# Stage 2: Build Next.js standalone frontend
# ============================================================================
FROM node:22-bookworm-slim AS web-build
WORKDIR /app

COPY --from=src /src/web/package.json /src/web/package-lock.json ./
RUN npm ci

ARG NEXT_PUBLIC_API_BASE_URL=
ARG API_PROXY_URL=http://127.0.0.1:8000
ENV NEXT_PUBLIC_API_BASE_URL=$NEXT_PUBLIC_API_BASE_URL \
    API_PROXY_URL=$API_PROXY_URL \
    NEXT_TELEMETRY_DISABLED=1

COPY --from=src /src/web/ ./
RUN npm run build

# ============================================================================
# Stage 3: Build FastAPI backend virtualenv with uv
# ============================================================================
FROM python:3.14-slim-bookworm AS api-deps

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

COPY --from=ghcr.io/astral-sh/uv:0.12.3 /uv /uvx /usr/local/bin/

WORKDIR /app/back
ENV UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy

COPY --from=src /src/back/pyproject.toml /src/back/uv.lock ./
RUN uv sync --no-dev --no-install-project --frozen

# ============================================================================
# Stage 4: Runtime (all-in-one container)
# ============================================================================
FROM ${BUILD_FROM}

ARG NODUM_VERSION
ARG BUILD_VERSION
ARG BUILD_ARCH

# System services: PostgreSQL + pgvector (built from source), Redis 7, Nginx, tini
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    curl \
    ca-certificates \
    nginx \
    postgresql \
    postgresql-client \
    redis-server \
    tini \
    tzdata \
    && PG_VER="$(ls /usr/lib/postgresql | sort -V | tail -n1)" \
    && apt-get install -y --no-install-recommends \
       build-essential \
       git \
       "postgresql-server-dev-${PG_VER}" \
    && git clone --depth 1 --branch v0.8.0 https://github.com/pgvector/pgvector.git /tmp/pgvector \
    && make -C /tmp/pgvector OPTFLAGS="" PG_CONFIG="/usr/lib/postgresql/${PG_VER}/bin/pg_config" \
    && make -C /tmp/pgvector install PG_CONFIG="/usr/lib/postgresql/${PG_VER}/bin/pg_config" \
    && rm -rf /tmp/pgvector \
    && apt-get purge -y --auto-remove build-essential git "postgresql-server-dev-${PG_VER}" \
    && rm -rf /var/lib/apt/lists/*

# Copy uv, MinIO binary, and glibc Node.js runtime
COPY --from=ghcr.io/astral-sh/uv:0.12.3 /uv /uvx /usr/local/bin/
COPY --from=ghcr.io/coollabsio/minio:RELEASE.2025-10-15T17-29-55Z /usr/bin/minio /usr/local/bin/minio
COPY --from=web-build /usr/local/bin/node /usr/local/bin/node

# Copy backend virtualenv and source
WORKDIR /app/back
COPY --from=api-deps /app/back/.venv /app/back/.venv
COPY --from=src /src/back/ /app/back/

# Copy Next.js standalone frontend
WORKDIR /app/web
COPY --from=web-build /app/.next/standalone ./
COPY --from=web-build /app/.next/static ./.next/static
COPY --from=web-build /app/public ./public

# Stubs for bashio + with-contenv (not built on an HA base image)
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN if ! command -v with-contenv >/dev/null 2>&1; then \
      sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub; \
      cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
      chmod +x /usr/bin/with-contenv; \
    fi

# Add-on configuration files
COPY nginx.conf /etc/nginx/nginx.conf
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

ENV UV_NO_SYNC=1 \
    UV_CACHE_DIR=/tmp/uv-cache \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    NODE_ENV=production \
    NEXT_TELEMETRY_DISABLED=1 \
    PATH="/app/back/.venv/bin:${PATH}"

# Persistent data directories + default options.json for local smoke tests
RUN mkdir -p /data/postgres /data/redis /data/redis-control /data/minio /run/postgresql \
    && chown postgres:postgres /data/postgres /run/postgresql \
    && echo '{"public_url":"","email_verification_required":false,"email_providers":"smtp","email_from_address":"noreply@localhost","email_from_name":"Nodum","smtp_host":"","smtp_port":587,"smtp_username":"","smtp_password":"","smtp_starttls":true,"smtp_use_ssl":false,"api_workers":2,"celery_concurrency":2,"log_level":"INFO","ai_allow_private_base_urls":false,"timezone":""}' \
       > /data/options.json

EXPOSE 8088

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["/run.sh"]
