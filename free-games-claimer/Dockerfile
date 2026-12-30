ARG BUILD_FROM=ghcr.io/p-adamiec/free-games-claimer-remaster:v1.18

# ============================================================================
# Runtime - based on official Free Games Claimer Remaster image (Debian Trixie)
# ============================================================================
FROM ${BUILD_FROM}

# Stubs for bashio + with-contenv (the upstream image is not built on a
# Home Assistant base image, so neither is available natively).
COPY bashio_stub.sh /usr/local/lib/bashio_stub.sh
COPY with-contenv   /usr/local/lib/with-contenv-stub
RUN sed -i 's/\r//' /usr/local/lib/bashio_stub.sh /usr/local/lib/with-contenv-stub \
    && if [ ! -e /usr/bin/with-contenv ]; then \
         cp /usr/local/lib/with-contenv-stub /usr/bin/with-contenv; \
         chmod +x /usr/bin/with-contenv; \
       fi

ARG BUILD_VERSION=1.18-ha3
ARG BUILD_ARCH=amd64

LABEL \
    io.hass.version="${BUILD_VERSION}" \
    io.hass.type="app" \
    io.hass.arch="${BUILD_ARCH}"

# Copy add-on entry script
COPY run.sh /run.sh
RUN sed -i 's/\r//' /run.sh && chmod a+x /run.sh

# Backport fix for upstream issue #116 (Steam _is_logged_in failing open and
# aborting VNC_LOGIN_TIMEOUT early when neither #account_pulldown nor /login/
# is present on the page). Remove once upstream v1.20 stable is released.
RUN grep -q "return { loggedIn: true, user: '' };" /fgc/src/stores/steam.py \
    && sed -i "s/return { loggedIn: true, user: '' };/return { loggedIn: false, user: '' };/" /fgc/src/stores/steam.py \
    && grep -q "return { loggedIn: false, user: '' };" /fgc/src/stores/steam.py

# Persist /fgc/data under /data/fgc for HAOS backups and seed default options.json
# for standalone Docker smoke tests (HA OS Supervisor overwrites /data/options.json).
RUN rm -rf /fgc/data \
    && mkdir -p /data/fgc/browser /data/fgc/screenshots \
    && ln -s /data/fgc /fgc/data \
    && echo '{"run_once":false,"run_on_startup":true,"scheduler_hours":12,"scheduler_fixed_times":"","scheduler_timezone":"","timezone":"","vnc_password":"","width":1280,"height":720,"show_browser":true,"notify":"","discord_webhook":"","steam":{"enabled":true},"epic":{"enabled":true},"prime":{"enabled":true},"gog":{"enabled":true},"env_vars":[]}' > /data/options.json

EXPOSE 7080 5900

ENTRYPOINT ["/run.sh"]
