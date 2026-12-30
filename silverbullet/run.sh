#!/usr/bin/with-contenv bashio
set -euo pipefail

FOLDER="$(bashio::config 'folder')"
SB_USER_NAME="$(bashio::config 'user')"
SB_PASS="$(bashio::config 'password')"
READ_ONLY="$(bashio::config 'read_only')"
INDEX_PAGE="$(bashio::config 'index_page')"
URL_PREFIX="$(bashio::config 'url_prefix')"
TIMEZONE="$(bashio::config 'timezone')"

FOLDER="${FOLDER:-/data/space}"
mkdir -p "${FOLDER}"

if [ -n "${TIMEZONE}" ]; then
    export TZ="${TIMEZONE}"
fi

export SB_HOSTNAME="0.0.0.0"
export SB_PORT="3005"
export SB_FOLDER="${FOLDER}"

if [ -n "${SB_USER_NAME}" ] && [ -n "${SB_PASS}" ]; then
    export SB_USER="${SB_USER_NAME}:${SB_PASS}"
    bashio::log.info "Authentication enabled for user '${SB_USER_NAME}'."
else
    bashio::log.warn "No user/password configured; SilverBullet is running without authentication."
fi

if [ "${READ_ONLY}" = "true" ]; then
    export SB_READ_ONLY="true"
fi

if [ -n "${INDEX_PAGE}" ]; then
    export SB_INDEX_PAGE="${INDEX_PAGE}"
fi

if [ -n "${URL_PREFIX}" ]; then
    export SB_URL_PREFIX="${URL_PREFIX}"
fi

bashio::log.info "Starting SilverBullet on port 3005 with folder ${SB_FOLDER}..."
exec /usr/local/bin/silverbullet "${SB_FOLDER}"
