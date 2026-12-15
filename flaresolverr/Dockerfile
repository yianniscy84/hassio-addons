ARG BUILD_FROM=ghcr.io/flaresolverr/flaresolverr:v3.5.2

# ============================================================================
# Runtime — based on official FlareSolverr image (Debian Bookworm / Python 3.11)
# ============================================================================
FROM ${BUILD_FROM}

USER root

# Stubs for bashio + with-contenv (the upstream image is not built on a
# Home Assistant base image, so neither is available natively).
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN if ! command -v with-contenv >/dev/null 2>&1; then \
      sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub; \
      cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
      chmod +x /usr/bin/with-contenv; \
    fi

ARG BUILD_VERSION=3.5.2-ha1
ARG BUILD_ARCH=amd64

# Fix undetected_chromedriver SIGPIPE under HAOS (/dev:ro mount):
# _start_detached opens stdin/stdout/stderr as PIPE and immediately exits,
# closing the pipe FDs and killing Chromium with SIGPIPE before DevTools starts.
RUN sed -i 's/from subprocess import PIPE/from subprocess import DEVNULL/; s/stdin=PIPE, stdout=PIPE, stderr=PIPE/stdin=DEVNULL, stdout=DEVNULL, stderr=DEVNULL/' /app/undetected_chromedriver/dprocess.py

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

# Copy app entry script
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Persistent data directory + default options.json for standalone smoke runs
RUN mkdir -p /data/config /data/logs \
    && echo '{"log_level":"info","log_html":false,"disable_media":false,"browser_wait_timeout":1,"test_url":"https://www.google.com","proxy_url":"","timezone":""}' > /data/options.json \
    && chown -R flaresolverr:flaresolverr /data

USER flaresolverr

EXPOSE 8191

ENTRYPOINT ["/usr/bin/dumb-init", "--"]
CMD ["/run.sh"]
