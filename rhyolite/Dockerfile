ARG BUILD_FROM=python:3.12-alpine
ARG RHYOLITE_VERSION=v0.5.0
ARG BUILD_VERSION=0.5.0-ha
ARG BUILD_ARCH=amd64

# Stage 1: Clone pinned upstream source
FROM alpine/git:2.47.2 AS src
ARG RHYOLITE_VERSION
WORKDIR /src
RUN git clone --depth 1 --branch "${RHYOLITE_VERSION}" https://github.com/yianniscy84/rhyolite.git .

# Stage 2: Build React + Vite frontend
FROM node:22-alpine AS frontend-builder
WORKDIR /build/frontend

COPY --from=src /src/frontend/package*.json ./
RUN npm ci

COPY --from=src /src/frontend/ ./
RUN npm run build

# Stage 3: Minimal Python runtime
FROM ${BUILD_FROM}

ARG BUILD_VERSION
ARG BUILD_ARCH

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    VAULT_DIR=/data/vault \
    STATIC_DIR=/app/static

RUN apk add --no-cache bash

COPY --from=src /src/backend/requirements.txt ./requirements.txt
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

COPY --from=src /src/backend/app ./app
COPY --from=src /src/sample_vault ./sample_vault
COPY --from=frontend-builder /build/frontend/dist ./static

# Stubs for bashio + with-contenv (the upstream base image is not an HA base image).
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN if ! command -v with-contenv >/dev/null 2>&1; then \
      sed -i 's/\r$//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub; \
      cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
      chmod +x /usr/bin/with-contenv; \
    fi

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

COPY run.sh /run.sh
RUN sed -i 's/\r$//' /run.sh && chmod a+x /run.sh

# Seed default options.json for local (non-HA) smoke tests.
# In HA OS the supervisor overwrites /data/options.json on start.
RUN mkdir -p /data/vault /share/rhyolite \
    && echo '{"vaults_dir":"/share/rhyolite","vault_dir":"","auth_secret":"","auth_cookie_secure":false,"read_only":false}' \
       > /data/options.json

EXPOSE 8090

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8090/api/health')" || exit 1

CMD ["/run.sh"]
