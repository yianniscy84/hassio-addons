#!/usr/bin/with-contenv bashio
# ============================================================================
# Jackett Home Assistant App — Entry Script
# ============================================================================

set -e

CONFIG_FILE=/data/options.json

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_FILE}" ]; then
    echo '{"log_requests":false,"tracing":false,"ignore_ssl_errors":false,"timezone":""}' > "${CONFIG_FILE}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
LOG_REQUESTS_OPT=$(bashio::config 'log_requests')
TRACING_OPT=$(bashio::config 'tracing')
IGNORE_SSL_OPT=$(bashio::config 'ignore_ssl_errors')
TIMEZONE_OPT=$(bashio::config 'timezone')

# ----------------------------------------------------------------------------
# Core Environment Settings
# ----------------------------------------------------------------------------
export XDG_CONFIG_HOME="/data/xdg"
export HOME="/data"

if [ -n "${TIMEZONE_OPT}" ]; then
    export TZ="${TIMEZONE_OPT}"
fi

mkdir -p /data/config /data/xdg

ARGS=(
    "--NoUpdates"
    "--ListenPublic"
    "--Port=9117"
    "--DataFolder=/data/config"
)

if [ "${LOG_REQUESTS_OPT}" = "true" ] || [ "${LOG_REQUESTS_OPT}" = "1" ]; then
    ARGS+=("--Logging")
fi

if [ "${TRACING_OPT}" = "true" ] || [ "${TRACING_OPT}" = "1" ]; then
    ARGS+=("--Tracing")
fi

if [ "${IGNORE_SSL_OPT}" = "true" ] || [ "${IGNORE_SSL_OPT}" = "1" ]; then
    ARGS+=("--IgnoreSslErrors=true")
fi

bashio::log.info "Starting Jackett on port 9117..."
bashio::log.info "Data directory: /data/config"

exec /opt/Jackett/jackett "${ARGS[@]}"
