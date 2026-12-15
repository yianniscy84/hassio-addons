#!/usr/bin/with-contenv bashio
# ============================================================================
# Prowlarr Home Assistant Add-on — Entry Script
# ============================================================================

set -e

CONFIG_FILE=/data/options.json

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_FILE}" ]; then
    echo '{"url_base":"","log_level":"info","timezone":""}' > "${CONFIG_FILE}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
URL_BASE_OPT=$(bashio::config 'url_base')
LOG_LEVEL_OPT=$(bashio::config 'log_level')
TIMEZONE_OPT=$(bashio::config 'timezone')

[ -z "${LOG_LEVEL_OPT}" ] && LOG_LEVEL_OPT="info"

# ----------------------------------------------------------------------------
# Core Environment Settings
# ----------------------------------------------------------------------------
export XDG_CONFIG_HOME="/data/xdg"
export PROWLARR__SERVER__PORT="9696"
export PROWLARR__SERVER__BINDADDRESS="*"
export PROWLARR__UPDATE__MECHANISM="Docker"
export PROWLARR__UPDATE__AUTOMATICALLY="false"
export PROWLARR__LOG__LEVEL="${LOG_LEVEL_OPT}"

if [ -n "${URL_BASE_OPT}" ]; then
    export PROWLARR__SERVER__URLBASE="${URL_BASE_OPT}"
fi

if [ -n "${TIMEZONE_OPT}" ]; then
    export TZ="${TIMEZONE_OPT}"
fi

mkdir -p /data/config /data/xdg

bashio::log.info "Starting Prowlarr on port 9696..."
bashio::log.info "Data directory: /data/config"
bashio::log.info "Log level: ${LOG_LEVEL_OPT}"
if [ -n "${URL_BASE_OPT}" ]; then
    bashio::log.info "URL base: ${URL_BASE_OPT}"
fi

exec /opt/Prowlarr/Prowlarr -nobrowser -data=/data/config
