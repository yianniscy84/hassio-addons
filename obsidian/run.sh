#!/bin/bash
# ============================================================================
# Obsidian Home Assistant Add-on — Entry Script
# ============================================================================

set -e

source /usr/local/lib/bashio_stub.sh

CONFIG_PATH=/data/options.json

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_PATH}" ]; then
    echo '{"vault_dir":"/share/obsidian","timezone":"","custom_user":"obsidian","password":"changeme","disable_dev_shm_usage":true}' > "${CONFIG_PATH}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
VAULT_DIR=$(bashio::config 'vault_dir')
TIMEZONE_OPT=$(bashio::config 'timezone')
CUSTOM_USER_OPT=$(bashio::config 'custom_user')
PASSWORD_OPT=$(bashio::config 'password')
DISABLE_DEV_SHM=$(bashio::config 'disable_dev_shm_usage')

[ -n "${VAULT_DIR}" ] || VAULT_DIR="/share/obsidian"
[ -n "${DISABLE_DEV_SHM}" ] || DISABLE_DEV_SHM="true"

# ----------------------------------------------------------------------------
# Persistent /config state -> /data/config (for HAOS Add-on Backups)
# Note: The upstream image declares `VOLUME /config`, so /config itself is a
# mountpoint and cannot be replaced with a symlink. Instead, persist its
# stateful subdirectories (.config, .local) into /data/config via symlinks.
# ----------------------------------------------------------------------------
mkdir -p /data/config/.config /data/config/.local /config

for sub in .config .local; do
    if [ -d "/config/${sub}" ] && [ ! -L "/config/${sub}" ]; then
        if [ -z "$(ls -A "/data/config/${sub}" 2>/dev/null)" ]; then
            cp -a "/config/${sub}/." "/data/config/${sub}/" 2>/dev/null || true
        fi
        rm -rf "/config/${sub}"
    fi
    ln -sfn "/data/config/${sub}" "/config/${sub}"
done

# ----------------------------------------------------------------------------
# Vault Directory (default /share/obsidian for Samba / Syncthing / Gemini)
# ----------------------------------------------------------------------------
mkdir -p "${VAULT_DIR}"
ln -sfn "${VAULT_DIR}" /config/Vaults

# LinuxServer s6-overlay runs the desktop session as user `abc` (1000:1000)
export PUID=1000
export PGID=1000
chown -R "${PUID}:${PGID}" /data/config "${VAULT_DIR}"

# ----------------------------------------------------------------------------
# Environment & Authentication
# ----------------------------------------------------------------------------
if [ -n "${TIMEZONE_OPT}" ]; then
    export TZ="${TIMEZONE_OPT}"
fi

if [ -n "${CUSTOM_USER_OPT}" ]; then
    export CUSTOM_USER="${CUSTOM_USER_OPT}"
fi

if [ -n "${PASSWORD_OPT}" ]; then
    export PASSWORD="${PASSWORD_OPT}"
fi

if [ "${CUSTOM_USER_OPT}" = "obsidian" ] && [ "${PASSWORD_OPT}" = "changeme" ]; then
    bashio::log.warn "Using default credentials (obsidian / changeme). Please update custom_user and password in the add-on Configuration tab!"
fi

# ----------------------------------------------------------------------------
# HAOS /dev/shm Mitigation (HAOS Supervisor defaults /dev/shm to 64MB)
# ----------------------------------------------------------------------------
if [ "${DISABLE_DEV_SHM}" = "true" ] || [ "${DISABLE_DEV_SHM}" = "1" ]; then
    if [ -x /opt/obsidian/obsidian ] && [ ! -e /opt/obsidian/obsidian.real ]; then
        mv /opt/obsidian/obsidian /opt/obsidian/obsidian.real
        cat << 'EOF' > /opt/obsidian/obsidian
#!/bin/sh
exec /opt/obsidian/obsidian.real --disable-dev-shm-usage "$@"
EOF
        chmod +x /opt/obsidian/obsidian
    fi
fi

bashio::log.info "Starting Obsidian (Selkies Web Desktop)..."
bashio::log.info "HTTPS Web UI: port 3001 (host 3003) | HTTP (reverse proxy): port 3000 (host 3002)"
bashio::log.info "Persistent config: /data/config -> /config"
bashio::log.info "Vault directory: ${VAULT_DIR} (linked at /config/Vaults)"

# Hand off PID 1 to LinuxServer's s6-overlay init
exec /init
