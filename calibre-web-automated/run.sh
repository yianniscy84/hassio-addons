#!/bin/bash
# ============================================================================
# Calibre-Web-Automated Home Assistant Add-on — Entry Script
# ============================================================================

set -e

if ! command -v bashio::config >/dev/null 2>&1; then
    # shellcheck disable=SC1091
    source /usr/local/lib/bashio_stub.sh
fi

CONFIG_FILE=/data/options.json

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_FILE}" ]; then
    echo '{"library_path":"/data/calibre-library","ingest_path":"/data/cwa-book-ingest","timezone":"","puid":1000,"pgid":1000,"network_share_mode":false,"disable_library_automount":false,"hardcover_token":""}' > "${CONFIG_FILE}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
LIBRARY_PATH_OPT=$(bashio::config 'library_path')
INGEST_PATH_OPT=$(bashio::config 'ingest_path')
TIMEZONE_OPT=$(bashio::config 'timezone')
PUID_OPT=$(bashio::config 'puid')
PGID_OPT=$(bashio::config 'pgid')
NETWORK_SHARE_MODE_OPT=$(bashio::config 'network_share_mode')
DISABLE_AUTOMOUNT_OPT=$(bashio::config 'disable_library_automount')
HARDCOVER_TOKEN_OPT=$(bashio::config 'hardcover_token')

# ----------------------------------------------------------------------------
# Persistent Storage Symlinks (/cwa-paths/* -> /data or configured media/share)
# ----------------------------------------------------------------------------
CONFIG_DATA_DIR="/data/config"
LIBRARY_DIR="${LIBRARY_PATH_OPT:-/data/calibre-library}"
INGEST_DIR="${INGEST_PATH_OPT:-/data/cwa-book-ingest}"

mkdir -p /cwa-paths "${CONFIG_DATA_DIR}" "${LIBRARY_DIR}" "${INGEST_DIR}"

ln -sfn "${CONFIG_DATA_DIR}" "/cwa-paths/config"
ln -sfn "${LIBRARY_DIR}" "/cwa-paths/calibre-library"
ln -sfn "${INGEST_DIR}" "/cwa-paths/cwa-book-ingest"

# Keep dirs.json aligned with the active symlinks
cat > /app/calibre-web-automated/dirs.json <<EOF
{
    "ingest_folder": "/cwa-paths/cwa-book-ingest",
    "calibre_library_dir": "/cwa-paths/calibre-library",
    "tmp_conversion_dir": "/cwa-paths/config/.cwa_conversion_tmp"
}
EOF

# ----------------------------------------------------------------------------
# Export Environment Variables for s6-overlay Services
# ----------------------------------------------------------------------------
export PUID="${PUID_OPT:-1000}"
export PGID="${PGID_OPT:-1000}"

if [ -n "${TIMEZONE_OPT}" ]; then
    export TZ="${TIMEZONE_OPT}"
fi

if [ "${NETWORK_SHARE_MODE_OPT}" = "true" ] || [ "${NETWORK_SHARE_MODE_OPT}" = "1" ]; then
    export NETWORK_SHARE_MODE="true"
else
    export NETWORK_SHARE_MODE="false"
    chown -R "${PUID}:${PGID}" "${CONFIG_DATA_DIR}" "${LIBRARY_DIR}" "${INGEST_DIR}" 2>/dev/null || true
fi

if [ "${DISABLE_AUTOMOUNT_OPT}" = "true" ] || [ "${DISABLE_AUTOMOUNT_OPT}" = "1" ]; then
    export DISABLE_LIBRARY_AUTOMOUNT="true"
else
    export DISABLE_LIBRARY_AUTOMOUNT="false"
fi

if [ -n "${HARDCOVER_TOKEN_OPT}" ]; then
    export HARDCOVER_TOKEN="${HARDCOVER_TOKEN_OPT}"
else
    unset HARDCOVER_TOKEN
fi

bashio::log.info "Starting Calibre-Web-Automated on port 8083..."
bashio::log.info "Config path:  /cwa-paths/config -> ${CONFIG_DATA_DIR}"
bashio::log.info "Library path: /cwa-paths/calibre-library -> ${LIBRARY_DIR}"
bashio::log.info "Ingest path:  /cwa-paths/cwa-book-ingest -> ${INGEST_DIR}"
bashio::log.info "PUID=${PUID} PGID=${PGID} NETWORK_SHARE_MODE=${NETWORK_SHARE_MODE}"

exec /init
