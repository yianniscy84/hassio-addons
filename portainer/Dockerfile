ARG BUILD_FROM=portainer/portainer-ce:2.45.6

# ============================================================================
# Stage 1: Upstream Portainer CE binary & static assets
# ============================================================================
FROM ${BUILD_FROM} AS portainer-upstream

# ============================================================================
# Stage 2: Runtime on Alpine 3.21
# ============================================================================
FROM alpine:3.21

RUN apk add --no-cache \
    bash \
    python3 \
    ca-certificates \
    tzdata \
    curl

COPY --from=portainer-upstream /portainer /portainer
COPY --from=portainer-upstream /public /public
COPY --from=portainer-upstream /mustache-templates /mustache-templates

# Stubs for bashio + with-contenv (local / non-HA builds)
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN if ! command -v with-contenv >/dev/null 2>&1; then \
      sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub; \
      cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
      chmod +x /usr/bin/with-contenv; \
    fi

ARG BUILD_VERSION=2.45.6-ha1
ARG BUILD_ARCH=amd64

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

RUN mkdir -p /data/portainer \
    && echo '{"timezone":"","log_level":"info","http_enabled":true}' > /data/options.json

EXPOSE 9000 9443 8000

WORKDIR /

ENTRYPOINT ["/run.sh"]
