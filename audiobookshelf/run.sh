#!/usr/bin/with-contenv bashio
# ============================================================================
# Audiobookshelf Home Assistant Add-on — Entry Script
# ============================================================================

set -e

CONFIG_FILE=/data/options.json

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_FILE}" ]; then
    echo '{"router_base_path":"","allow_iframe":true,"backup_path":"/data/backups","log_level":"info","timezone":""}' > "${CONFIG_FILE}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
ROUTER_BASE_PATH_OPT=$(bashio::config 'router_base_path')
ALLOW_IFRAME_OPT=$(bashio::config 'allow_iframe')
BACKUP_PATH_OPT=$(bashio::config 'backup_path')
LOG_LEVEL_OPT=$(bashio::config 'log_level')
TIMEZONE_OPT=$(bashio::config 'timezone')

# ----------------------------------------------------------------------------
# Core Environment Settings
# ----------------------------------------------------------------------------
export PORT=13378
export CONFIG_PATH="/data/config"
export METADATA_PATH="/data/metadata"
export SOURCE="docker"

# Ensure data directories exist
mkdir -p "${CONFIG_PATH}" "${METADATA_PATH}"

# Backups path
if [ -n "${BACKUP_PATH_OPT}" ]; then
    export BACKUP_PATH="${BACKUP_PATH_OPT}"
    mkdir -p "${BACKUP_PATH}"
else
    export BACKUP_PATH="/data/backups"
    mkdir -p "${BACKUP_PATH}"
fi

# Allow Iframe (default enabled for Home Assistant iframe embedding)
if [ "${ALLOW_IFRAME_OPT}" = "true" ] || [ "${ALLOW_IFRAME_OPT}" = "1" ] || [ -z "${ALLOW_IFRAME_OPT}" ]; then
    export ALLOW_IFRAME="1"
else
    export ALLOW_IFRAME="0"
fi

# Route base path (only set if explicitly configured; unset allows upstream /audiobookshelf default)
if [ -n "${ROUTER_BASE_PATH_OPT}" ]; then
    export ROUTER_BASE_PATH="${ROUTER_BASE_PATH_OPT}"
else
    unset ROUTER_BASE_PATH
fi

# Timezone configuration
if [ -n "${TIMEZONE_OPT}" ]; then
    export TZ="${TIMEZONE_OPT}"
fi

# Set log level / query profiling if requested
if [ "${LOG_LEVEL_OPT}" = "debug" ]; then
    export QUERY_LOGGING="log"
fi

# ----------------------------------------------------------------------------
# Convenience Media Directories & Symlinks
# ----------------------------------------------------------------------------
# If /media is available (from Home Assistant volume mapping), ensure
# standard media subfolders exist and link them to root convenience paths.
if [ -d "/media" ]; then
    mkdir -p /media/audiobooks /media/podcasts 2>/dev/null || true
    if [ ! -e "/audiobooks" ]; then
        ln -s /media/audiobooks /audiobooks 2>/dev/null || true
    fi
    if [ ! -e "/podcasts" ]; then
        ln -s /media/podcasts /podcasts 2>/dev/null || true
    fi
fi

bashio::log.info "Starting Audiobookshelf on port ${PORT}..."
bashio::log.info "Config path: ${CONFIG_PATH}"
bashio::log.info "Metadata path: ${METADATA_PATH}"
bashio::log.info "Router base path: '${ROUTER_BASE_PATH}'"

cd /app
exec node dist-server/index.js
