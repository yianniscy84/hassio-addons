#!/usr/bin/with-contenv bashio
# ============================================================================
# Portainer Home Assistant Add-on — Entry Script
# ============================================================================

set -e

CONFIG_PATH=/data/options.json
DATA_DIR=/data/portainer

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_PATH}" ]; then
    echo '{"timezone":"","log_level":"info","http_enabled":true}' > "${CONFIG_PATH}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
TIMEZONE_OPT=$(bashio::config 'timezone')
LOG_LEVEL_OPT=$(bashio::config 'log_level')
HTTP_ENABLED_OPT=$(bashio::config 'http_enabled')

[ -n "${LOG_LEVEL_OPT}" ] || LOG_LEVEL_OPT="info"
LOG_LEVEL_UPPER=$(printf '%s' "${LOG_LEVEL_OPT}" | tr '[:lower:]' '[:upper:]')
[ -n "${HTTP_ENABLED_OPT}" ] || HTTP_ENABLED_OPT="true"

if [ -n "${TIMEZONE_OPT}" ]; then
    export TZ="${TIMEZONE_OPT}"
fi

mkdir -p "${DATA_DIR}"

if [ ! -S /var/run/docker.sock ]; then
    bashio::log.warn "/var/run/docker.sock not found! Make sure Protection mode is disabled on the Portainer add-on Info page in Home Assistant."
fi

ARGS=(
    --data "${DATA_DIR}"
    --bind ":9000"
    --bind-https ":9443"
    --tunnel-port "8000"
    --log-level "${LOG_LEVEL_UPPER}"
)

if [ "${HTTP_ENABLED_OPT}" = "true" ] || [ "${HTTP_ENABLED_OPT}" = "1" ]; then
    ARGS+=(--http-enabled)
fi

bashio::log.info "Starting Portainer CE (data=${DATA_DIR}, log_level=${LOG_LEVEL_OPT}, http_enabled=${HTTP_ENABLED_OPT})..."
exec /portainer "${ARGS[@]}"
