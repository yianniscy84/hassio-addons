#!/usr/bin/with-contenv bashio
# ============================================================================
# Trilium Home Assistant Add-on — Entry Script
# ============================================================================

set -e

CONFIG_PATH=/data/options.json
DATA_DIR=/data/trilium-data

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_PATH}" ]; then
    echo '{"instance_name":"","timezone":"","log_retention_days":90,"read_only":false,"trusted_reverse_proxy":"","TRILIUM_SECURITY_BACKEND_SCRIPTING_ENABLED":false,"TRILIUM_SECURITY_SQL_CONSOLE_ENABLED":false}' > "${CONFIG_PATH}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
INSTANCE_NAME=$(bashio::config 'instance_name')
TIMEZONE_OPT=$(bashio::config 'timezone')
LOG_RETENTION_DAYS=$(bashio::config 'log_retention_days')
READ_ONLY=$(bashio::config 'read_only')
TRUSTED_REVERSE_PROXY=$(bashio::config 'trusted_reverse_proxy')
SEC_BACKEND_SCRIPTING=$(bashio::config 'TRILIUM_SECURITY_BACKEND_SCRIPTING_ENABLED')
SEC_SQL_CONSOLE=$(bashio::config 'TRILIUM_SECURITY_SQL_CONSOLE_ENABLED')

# Defaults when running outside the HA supervisor (the stub returns '' for missing keys)
[ -n "${LOG_RETENTION_DAYS}" ] || LOG_RETENTION_DAYS=90

# ----------------------------------------------------------------------------
# Core Environment Settings
# ----------------------------------------------------------------------------
# Data directory (also set as an image ENV so the upstream healthcheck agrees).
export TRILIUM_DATA_DIR="${DATA_DIR}"

# Bind address and port. The port matches the container port in config.yaml.
export TRILIUM_NETWORK_HOST="0.0.0.0"
export TRILIUM_NETWORK_PORT=8080

# ----------------------------------------------------------------------------
# Apply Configuration Options
# ----------------------------------------------------------------------------
if [ -n "${INSTANCE_NAME}" ]; then
    export TRILIUM_GENERAL_INSTANCENAME="${INSTANCE_NAME}"
fi

if [ "${READ_ONLY}" = "true" ] || [ "${READ_ONLY}" = "1" ]; then
    export TRILIUM_GENERAL_READONLY="true"
fi

if [ -n "${TRUSTED_REVERSE_PROXY}" ] && [ "${TRUSTED_REVERSE_PROXY}" != "false" ]; then
    # Upstream passes this straight to Express `trust proxy` + proxy-addr, which
    # accepts `loopback`, `linklocal`, `uniquelocal`, an IP, a CIDR, or a
    # comma-separated list. A boolean `true` cannot be conveyed through an
    # environment variable (it would be the string "true", which proxy-addr
    # rejects), so use `loopback`/`linklocal`/`uniquelocal` or an address.
    export TRILIUM_NETWORK_TRUSTEDREVERSEPROXY="${TRUSTED_REVERSE_PROXY}"
fi

export TRILIUM_LOGGING_RETENTIONDAYS="${LOG_RETENTION_DAYS}"

if [ "${SEC_BACKEND_SCRIPTING}" = "true" ] || [ "${SEC_BACKEND_SCRIPTING}" = "1" ]; then
    export TRILIUM_SECURITY_BACKEND_SCRIPTING_ENABLED="true"
else
    export TRILIUM_SECURITY_BACKEND_SCRIPTING_ENABLED="false"
fi

if [ "${SEC_SQL_CONSOLE}" = "true" ] || [ "${SEC_SQL_CONSOLE}" = "1" ]; then
    export TRILIUM_SECURITY_SQL_CONSOLE_ENABLED="true"
else
    export TRILIUM_SECURITY_SQL_CONSOLE_ENABLED="false"
fi

if [ -n "${TIMEZONE_OPT}" ]; then
    export TZ="${TIMEZONE_OPT}"
fi

# ----------------------------------------------------------------------------
# Prepare storage — Trilium runs as the `node` user (UID/GID 1000)
# ----------------------------------------------------------------------------
# The upstream entrypoint only chowns /home/node, so the data directory under
# /data is prepared here. /data itself stays root-owned.
mkdir -p "${DATA_DIR}"
chown -R 1000:1000 "${DATA_DIR}"

bashio::log.info "Starting Trilium on port ${TRILIUM_NETWORK_PORT}..."
bashio::log.info "Data directory: ${DATA_DIR}"
bashio::log.info "Instance name: '${INSTANCE_NAME}'"
bashio::log.info "Read only: ${READ_ONLY:-false}"
bashio::log.info "Log retention: ${LOG_RETENTION_DAYS} days"
bashio::log.info "Backend scripting: ${TRILIUM_SECURITY_BACKEND_SCRIPTING_ENABLED}"
bashio::log.info "SQL console: ${TRILIUM_SECURITY_SQL_CONSOLE_ENABLED}"

# Re-enter the upstream entrypoint: it remaps ownership when USER_UID/USER_GID
# are set and then drops privileges to the `node` user before starting node.
cd /usr/src/app
exec sh ./start-docker.sh
