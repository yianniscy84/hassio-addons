#!/usr/bin/with-contenv bashio
# ============================================================================
# Vaultwarden Home Assistant Add-on — Entry Script
# ============================================================================

set -e

CONFIG_PATH=/data/options.json

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_PATH}" ]; then
    echo '{"domain":"","admin_token":"","signups_allowed":true,"signups_verify":false,"signups_domains_whitelist":"","invitations_allowed":true,"show_password_hint":false,"emergency_access_allowed":true,"websocket_enabled":true,"log_level":"info","db_url":"","smtp_host":"","smtp_from":"","smtp_from_name":"Vaultwarden","smtp_port":587,"smtp_security":"starttls","smtp_username":"","smtp_password":""}' > "${CONFIG_PATH}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
DOMAIN_OPT=$(bashio::config 'domain')
ADMIN_TOKEN_OPT=$(bashio::config 'admin_token')
SIGNUPS_ALLOWED_OPT=$(bashio::config 'signups_allowed')
SIGNUPS_VERIFY_OPT=$(bashio::config 'signups_verify')
SIGNUPS_DOMAINS_OPT=$(bashio::config 'signups_domains_whitelist')
INVITATIONS_ALLOWED_OPT=$(bashio::config 'invitations_allowed')
SHOW_PASSWORD_HINT_OPT=$(bashio::config 'show_password_hint')
EMERGENCY_ACCESS_OPT=$(bashio::config 'emergency_access_allowed')
WEBSOCKET_ENABLED_OPT=$(bashio::config 'websocket_enabled')
LOG_LEVEL_OPT=$(bashio::config 'log_level')
DB_URL_OPT=$(bashio::config 'db_url')

SMTP_HOST_OPT=$(bashio::config 'smtp_host')
SMTP_FROM_OPT=$(bashio::config 'smtp_from')
SMTP_FROM_NAME_OPT=$(bashio::config 'smtp_from_name')
SMTP_PORT_OPT=$(bashio::config 'smtp_port')
SMTP_SECURITY_OPT=$(bashio::config 'smtp_security')
SMTP_USERNAME_OPT=$(bashio::config 'smtp_username')
SMTP_PASSWORD_OPT=$(bashio::config 'smtp_password')

# ----------------------------------------------------------------------------
# Core Environment Settings
# ----------------------------------------------------------------------------
export DATA_FOLDER="/data"
export ROCKET_ADDRESS="0.0.0.0"
export ROCKET_PORT=8000
export WEB_VAULT_ENABLED=true
export WEB_VAULT_FOLDER="/web-vault"

# Log level
if [ -n "${LOG_LEVEL_OPT}" ]; then
    export LOG_LEVEL="${LOG_LEVEL_OPT}"
else
    export LOG_LEVEL="info"
fi

# Domain configuration
if [ -n "${DOMAIN_OPT}" ]; then
    bashio::log.info "Configuring external domain: ${DOMAIN_OPT}"
    export DOMAIN="${DOMAIN_OPT}"
fi

# Admin token configuration (/admin panel)
if [ -n "${ADMIN_TOKEN_OPT}" ]; then
    bashio::log.info "Admin portal enabled at /admin"
    export ADMIN_TOKEN="${ADMIN_TOKEN_OPT}"
fi

# Signups & access policies
if [ -n "${SIGNUPS_ALLOWED_OPT}" ]; then
    export SIGNUPS_ALLOWED="${SIGNUPS_ALLOWED_OPT}"
fi

if [ -n "${SIGNUPS_VERIFY_OPT}" ]; then
    export SIGNUPS_VERIFY="${SIGNUPS_VERIFY_OPT}"
fi

if [ -n "${SIGNUPS_DOMAINS_OPT}" ]; then
    export SIGNUPS_DOMAINS_WHITELIST="${SIGNUPS_DOMAINS_OPT}"
fi

if [ -n "${INVITATIONS_ALLOWED_OPT}" ]; then
    export INVITATIONS_ALLOWED="${INVITATIONS_ALLOWED_OPT}"
fi

if [ -n "${SHOW_PASSWORD_HINT_OPT}" ]; then
    export SHOW_PASSWORD_HINT="${SHOW_PASSWORD_HINT_OPT}"
fi

if [ -n "${EMERGENCY_ACCESS_OPT}" ]; then
    export EMERGENCY_ACCESS_ALLOWED="${EMERGENCY_ACCESS_OPT}"
fi

if [ -n "${WEBSOCKET_ENABLED_OPT}" ]; then
    export WEBSOCKET_ENABLED="${WEBSOCKET_ENABLED_OPT}"
fi

# Database: SQLite default in /data or external PostgreSQL/MySQL
if [ -n "${DB_URL_OPT}" ]; then
    # Mask credentials for logging
    MASKED_URL=$(printf '%s' "${DB_URL_OPT}" | sed -E 's#^([a-zA-Z+]+://[^:/]+):[^@]*@#\1:***@#')
    bashio::log.info "Connecting to external database: ${MASKED_URL}"
    export DATABASE_URL="${DB_URL_OPT}"
else
    bashio::log.info "Using embedded SQLite database at /data/db.sqlite3"
fi

# SMTP configuration
if [ -n "${SMTP_HOST_OPT}" ]; then
    bashio::log.info "Configuring SMTP email relay: ${SMTP_HOST_OPT}"
    export SMTP_HOST="${SMTP_HOST_OPT}"
    export SMTP_FROM="${SMTP_FROM_OPT:-vaultwarden@localhost}"
    export SMTP_FROM_NAME="${SMTP_FROM_NAME_OPT:-Vaultwarden}"
    export SMTP_PORT="${SMTP_PORT_OPT:-587}"
    export SMTP_SECURITY="${SMTP_SECURITY_OPT:-starttls}"
    [ -n "${SMTP_USERNAME_OPT}" ] && export SMTP_USERNAME="${SMTP_USERNAME_OPT}"
    [ -n "${SMTP_PASSWORD_OPT}" ] && export SMTP_PASSWORD="${SMTP_PASSWORD_OPT}"
fi

# ----------------------------------------------------------------------------
# Launch Vaultwarden Server
# ----------------------------------------------------------------------------
bashio::log.info "Starting Vaultwarden server on port ${ROCKET_PORT}..."

if [ -x "/start.sh" ]; then
    exec /start.sh
else
    exec /vaultwarden
fi
