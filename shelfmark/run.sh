#!/usr/bin/with-contenv bashio
# ============================================================================
# Shelfmark Home Assistant App — Entry Script
# ============================================================================

set -e

CONFIG_FILE=/data/options.json

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_FILE}" ]; then
    echo '{"ingest_dir":"/data/books","search_mode":"universal","timezone":"","puid":0,"pgid":0,"api_key":"","use_cf_bypass":true}' > "${CONFIG_FILE}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
INGEST_DIR_OPT=$(bashio::config 'ingest_dir')
SEARCH_MODE_OPT=$(bashio::config 'search_mode')
TIMEZONE_OPT=$(bashio::config 'timezone')
PUID_OPT=$(bashio::config 'puid')
PGID_OPT=$(bashio::config 'pgid')
API_KEY_OPT=$(bashio::config 'api_key')
USE_CF_BYPASS_OPT=$(bashio::config 'use_cf_bypass')

# ----------------------------------------------------------------------------
# Core Environment Settings
# ----------------------------------------------------------------------------
export FLASK_HOST="0.0.0.0"
export FLASK_PORT="8084"
export CONFIG_DIR="/data/config"
export LOG_ROOT="/data/logs"
export TMP_DIR="/tmp/shelfmark"
export DOCKERMODE="true"

mkdir -p "${CONFIG_DIR}" "${LOG_ROOT}" "${TMP_DIR}"

# Ingest / destination directory
if [ -n "${INGEST_DIR_OPT}" ]; then
    export INGEST_DIR="${INGEST_DIR_OPT}"
else
    export INGEST_DIR="/data/books"
fi
mkdir -p "${INGEST_DIR}"

# Symlink /books to INGEST_DIR if it's a different path and /books is empty/default
if [ "${INGEST_DIR}" != "/books" ]; then
    if [ -d "/books" ] && [ ! -L "/books" ] && [ -z "$(ls -A /books 2>/dev/null)" ]; then
        rmdir /books
        ln -s "${INGEST_DIR}" /books
    elif [ ! -e "/books" ] || [ -L "/books" ]; then
        ln -sfn "${INGEST_DIR}" /books
    fi
fi

# Search mode
if [ -n "${SEARCH_MODE_OPT}" ]; then
    export SEARCH_MODE="${SEARCH_MODE_OPT}"
else
    export SEARCH_MODE="universal"
fi

# Built-in Cloudflare bypass
if [ "${USE_CF_BYPASS_OPT}" = "false" ] || [ "${USE_CF_BYPASS_OPT}" = "0" ]; then
    export USE_CF_BYPASS="false"
else
    export USE_CF_BYPASS="true"
fi

# Runtime UID/GID (defaults to 0 for HAOS /media and /share compatibility)
if [ -n "${PUID_OPT}" ]; then
    export PUID="${PUID_OPT}"
else
    export PUID="0"
fi

if [ -n "${PGID_OPT}" ]; then
    export PGID="${PGID_OPT}"
else
    export PGID="0"
fi

# Timezone
if [ -n "${TIMEZONE_OPT}" ]; then
    export TZ="${TIMEZONE_OPT}"
fi

# Optional static API key
if [ -n "${API_KEY_OPT}" ]; then
    export SHELFMARK_API_KEY="${API_KEY_OPT}"
fi

bashio::log.info "Starting Shelfmark on port ${FLASK_PORT}..."
bashio::log.info "Config dir: ${CONFIG_DIR}"
bashio::log.info "Ingest dir: ${INGEST_DIR}"
bashio::log.info "Search mode: ${SEARCH_MODE}"
bashio::log.info "Runtime UID:GID = ${PUID}:${PGID}"

cd /app
exec /app/entrypoint.sh
