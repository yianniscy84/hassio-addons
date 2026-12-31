#!/usr/bin/with-contenv bashio

# ============================================================================
# Rhyolite Entry Script (Home Assistant OS add-on)
# ============================================================================

CONFIG_PATH="/data/options.json"

if [ -f "${CONFIG_PATH}" ]; then
    bashio::log.info "Loading Home Assistant options from ${CONFIG_PATH}"

    HA_VAULTS_DIR=$(bashio::config 'vaults_dir')
    HA_VAULT_DIR=$(bashio::config 'vault_dir')
    HA_AUTH_USERNAME=$(bashio::config 'auth_username')
    HA_AUTH_PASSWORD=$(bashio::config 'auth_password')
    HA_AUTH_SECRET=$(bashio::config 'auth_secret')
    HA_AUTH_COOKIE_SECURE=$(bashio::config 'auth_cookie_secure')
    HA_READ_ONLY=$(bashio::config 'read_only')

    if [ -n "${HA_VAULT_DIR}" ]; then
        export VAULT_DIR="${HA_VAULT_DIR}"
        unset VAULTS_DIR
    elif [ -n "${HA_VAULTS_DIR}" ]; then
        export VAULTS_DIR="${HA_VAULTS_DIR}"
    fi

    [ -n "${HA_AUTH_USERNAME}" ] && export AUTH_USERNAME="${HA_AUTH_USERNAME}"
    [ -n "${HA_AUTH_PASSWORD}" ] && export AUTH_PASSWORD="${HA_AUTH_PASSWORD}"
    [ -n "${HA_AUTH_COOKIE_SECURE}" ] && export AUTH_COOKIE_SECURE="${HA_AUTH_COOKIE_SECURE}"
    [ -n "${HA_READ_ONLY}" ] && export READ_ONLY="${HA_READ_ONLY}"

    if [ -n "${HA_AUTH_SECRET}" ]; then
        export AUTH_SECRET="${HA_AUTH_SECRET}"
    fi
fi

# Persist a generated signing secret across restarts/rebuilds
if [ -z "${AUTH_SECRET:-}" ] && [ -n "${AUTH_USERNAME:-}" ] && [ -n "${AUTH_PASSWORD:-}" ]; then
    SECRET_FILE="${AUTH_SECRET_FILE:-/data/auth_secret}"
    mkdir -p "$(dirname "${SECRET_FILE}")"
    if [ -f "${SECRET_FILE}" ]; then
        export AUTH_SECRET="$(cat "${SECRET_FILE}")"
    else
        GENERATED_SECRET="$(python3 -c 'import secrets; print(secrets.token_urlsafe(32))')"
        printf '%s' "${GENERATED_SECRET}" > "${SECRET_FILE}"
        chmod 600 "${SECRET_FILE}"
        export AUTH_SECRET="${GENERATED_SECRET}"
    fi
fi

# Ensure target vault directory exists and has a starter note on first boot
if [ -n "${VAULTS_DIR:-}" ]; then
    mkdir -p "${VAULTS_DIR}"
    if [ -z "$(find "${VAULTS_DIR}" -mindepth 1 -maxdepth 1 -type d ! -name '.*' 2>/dev/null)" ]; then
        mkdir -p "${VAULTS_DIR}/Default"
        if [ ! -f "${VAULTS_DIR}/Default/Welcome.md" ]; then
            cat > "${VAULTS_DIR}/Default/Welcome.md" << 'EOF'
# Welcome to Rhyolite

Your self-hosted Markdown vault is ready.

- Create notes with **Ctrl+K** or the sidebar toolbar.
- Use `[[wikilinks]]`, `#tags`, and `- [ ]` tasks.
- Switch or create additional vaults from the dropdown at the bottom of the sidebar.
EOF
        fi
    fi
    bashio::log.info "Starting Rhyolite in multi-vault mode (${VAULTS_DIR})"
else
    export VAULT_DIR="${VAULT_DIR:-/data/vault}"
    mkdir -p "${VAULT_DIR}"
    bashio::log.info "Starting Rhyolite in single-vault mode (${VAULT_DIR})"
fi

export STATIC_DIR="${STATIC_DIR:-/app/static}"

exec uvicorn app.main:app --host 0.0.0.0 --port 8090
