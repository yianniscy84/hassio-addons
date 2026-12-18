#!/bin/bash
# ============================================================================
# Selkies Home Assistant Add-on — Entry Script
# ============================================================================

set -e

source /usr/local/lib/bashio_stub.sh

CONFIG_PATH=/data/options.json

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_PATH}" ]; then
    echo '{"basic_auth_user":"ubuntu","password":"changeme","enable_https":true,"mode":"websockets","enable_dual_mode":true,"wayland":false,"timezone":"","disable_dev_shm_usage":true}' > "${CONFIG_PATH}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
BASIC_AUTH_USER_OPT=$(bashio::config 'basic_auth_user')
PASSWORD_OPT=$(bashio::config 'password')
ENABLE_HTTPS_OPT=$(bashio::config 'enable_https')
MODE_OPT=$(bashio::config 'mode')
ENABLE_DUAL_MODE_OPT=$(bashio::config 'enable_dual_mode')
WAYLAND_OPT=$(bashio::config 'wayland')
TIMEZONE_OPT=$(bashio::config 'timezone')
DISABLE_DEV_SHM=$(bashio::config 'disable_dev_shm_usage')

[ -n "${ENABLE_HTTPS_OPT}" ] || ENABLE_HTTPS_OPT="true"
[ -n "${MODE_OPT}" ] || MODE_OPT="websockets"
[ -n "${ENABLE_DUAL_MODE_OPT}" ] || ENABLE_DUAL_MODE_OPT="true"
[ -n "${WAYLAND_OPT}" ] || WAYLAND_OPT="false"
[ -n "${DISABLE_DEV_SHM}" ] || DISABLE_DEV_SHM="true"

# ----------------------------------------------------------------------------
# Persistent /home/ubuntu state -> /data/home (for HAOS Add-on Backups)
# ----------------------------------------------------------------------------
mkdir -p /data/home

if [ -d /home/ubuntu ] && [ ! -L /home/ubuntu ]; then
    if [ -z "$(ls -A /data/home 2>/dev/null)" ]; then
        cp -a /home/ubuntu/. /data/home/ 2>/dev/null || true
    fi
    rm -rf /home/ubuntu
fi
ln -sfn /data/home /home/ubuntu

if [ -d /share ]; then
    ln -sfn /share /data/home/share
fi

chown -R 1000:1000 /data/home

# ----------------------------------------------------------------------------
# Environment & Authentication
# ----------------------------------------------------------------------------
export SELKIES_PORT=8080
export SELKIES_ENABLE_HTTPS="${ENABLE_HTTPS_OPT}"
export SELKIES_MODE="${MODE_OPT}"
export SELKIES_ENABLE_DUAL_MODE="${ENABLE_DUAL_MODE_OPT}"
export SELKIES_WAYLAND="${WAYLAND_OPT}"

if [ -n "${TIMEZONE_OPT}" ]; then
    export TZ="${TIMEZONE_OPT}"
fi

if [ -n "${PASSWORD_OPT}" ]; then
    export PASSWD="${PASSWORD_OPT}"
    export SELKIES_BASIC_AUTH_PASSWORD="${PASSWORD_OPT}"
fi

if [ -n "${BASIC_AUTH_USER_OPT}" ]; then
    export SELKIES_BASIC_AUTH_USER="${BASIC_AUTH_USER_OPT}"
fi

if [ -n "${BASIC_AUTH_USER_OPT}" ] && [ -n "${PASSWORD_OPT}" ]; then
    export SELKIES_ENABLE_BASIC_AUTH="true"
else
    export SELKIES_ENABLE_BASIC_AUTH="false"
fi

if [ "${PASSWORD_OPT}" = "changeme" ]; then
    bashio::log.warn "Using default password (changeme). Please update password in the add-on Configuration tab!"
fi

# ----------------------------------------------------------------------------
# HAOS /dev/shm Mitigation (HAOS Supervisor defaults /dev/shm to 64MB)
# ----------------------------------------------------------------------------
if [ "${DISABLE_DEV_SHM}" = "true" ] || [ "${DISABLE_DEV_SHM}" = "1" ]; then
    export QTWEBENGINE_CHROMIUM_FLAGS="--disable-dev-shm-usage"
    export CHROMIUM_FLAGS="--disable-dev-shm-usage"
    for browser_bin in /usr/bin/chromium /usr/bin/chromium-browser /usr/bin/google-chrome; do
        if [ -x "${browser_bin}" ] && [ ! -e "${browser_bin}.real" ]; then
            mv "${browser_bin}" "${browser_bin}.real"
            cat << EOF > "${browser_bin}"
#!/bin/sh
exec ${browser_bin}.real --disable-dev-shm-usage "\$@"
EOF
            chmod +x "${browser_bin}"
        fi
    done
fi

bashio::log.info "Starting Selkies Web Desktop..."
if [ "${ENABLE_HTTPS_OPT}" = "true" ]; then
    bashio::log.info "HTTPS Web UI: port 8080 (default host port 8085)"
else
    bashio::log.info "HTTP Web UI (reverse proxy mode): port 8080 (default host port 8085)"
fi
bashio::log.info "Transport mode: ${MODE_OPT} (dual_mode=${ENABLE_DUAL_MODE_OPT}, wayland=${WAYLAND_OPT})"
bashio::log.info "Persistent home: /data/home -> /home/ubuntu"

# Hand off to Selkies entrypoint as session user ubuntu (1000:1000)
if command -v runuser >/dev/null 2>&1; then
    exec runuser -u ubuntu -- /etc/container-entrypoint.sh
else
    exec su -p -s /bin/bash ubuntu -c "exec /etc/container-entrypoint.sh"
fi
