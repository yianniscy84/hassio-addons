#!/usr/bin/with-contenv bashio
# ============================================================================
# FlareSolverr Home Assistant App — Entry Script
# ============================================================================

set -e

CONFIG_FILE=/data/options.json

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_FILE}" ]; then
    echo '{"log_level":"info","log_html":false,"disable_media":false,"browser_wait_timeout":1,"test_url":"https://www.google.com","proxy_url":"","timezone":""}' > "${CONFIG_FILE}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
LOG_LEVEL_OPT=$(bashio::config 'log_level')
LOG_HTML_OPT=$(bashio::config 'log_html')
DISABLE_MEDIA_OPT=$(bashio::config 'disable_media')
BROWSER_WAIT_OPT=$(bashio::config 'browser_wait_timeout')
TEST_URL_OPT=$(bashio::config 'test_url')
PROXY_URL_OPT=$(bashio::config 'proxy_url')
TIMEZONE_OPT=$(bashio::config 'timezone')

# ----------------------------------------------------------------------------
# Core Environment Settings
# ----------------------------------------------------------------------------
export HOST="0.0.0.0"
export PORT="8191"
export HEADLESS="true"

export LOG_LEVEL="${LOG_LEVEL_OPT:-info}"
export LOG_HTML="${LOG_HTML_OPT:-false}"
export DISABLE_MEDIA="${DISABLE_MEDIA_OPT:-false}"
export BROWSER_WAIT_TIMEOUT="${BROWSER_WAIT_OPT:-1}"
export TEST_URL="${TEST_URL_OPT:-https://www.google.com}"

if [ -n "${PROXY_URL_OPT}" ]; then
    export PROXY_URL="${PROXY_URL_OPT}"
fi

if [ -n "${TIMEZONE_OPT}" ]; then
    export TZ="${TIMEZONE_OPT}"
fi

mkdir -p /data/config /data/logs 2>/dev/null || true

bashio::log.info "Starting FlareSolverr on port ${PORT}..."
bashio::log.info "Log level: ${LOG_LEVEL}"

exec /usr/local/bin/python -u /app/flaresolverr.py
