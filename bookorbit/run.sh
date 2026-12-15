#!/usr/bin/with-contenv bashio
# ============================================================================
# BookOrbit Home Assistant App — Entry Script
# ============================================================================

set -e

CONFIG_PATH=/data/options.json

if [ ! -f "${CONFIG_PATH}" ]; then
    echo '{"app_url":"","books_path":"/data/books","database_url":"","setup_bootstrap_token":"","disable_local_auth":false,"log_level":"info"}' > "${CONFIG_PATH}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
APP_URL_OPT=$(bashio::config 'app_url')
BOOKS_PATH=$(bashio::config 'books_path')
DATABASE_URL_OPT=$(bashio::config 'database_url')
SETUP_TOKEN_OPT=$(bashio::config 'setup_bootstrap_token')
DISABLE_LOCAL_AUTH=$(bashio::config 'disable_local_auth')
LOG_LEVEL=$(bashio::config 'log_level')

[ -z "${BOOKS_PATH}" ] && BOOKS_PATH="/data/books"
[ -z "${LOG_LEVEL}" ] && LOG_LEVEL="info"
[ -z "${DISABLE_LOCAL_AUTH}" ] && DISABLE_LOCAL_AUTH="false"

# ----------------------------------------------------------------------------
# Generate & Persist Secrets in /data/.secrets
# ----------------------------------------------------------------------------
SECRETS_DIR="/data/.secrets"
mkdir -p "${SECRETS_DIR}"
chmod 700 "${SECRETS_DIR}"

ensure_secret() {
    var_name="$1"
    file_name="$2"
    secret_path="${SECRETS_DIR}/${file_name}"
    if [ ! -f "${secret_path}" ]; then
        node -e 'console.log(require("crypto").randomBytes(32).toString("hex"))' > "${secret_path}"
        chmod 600 "${secret_path}"
    fi
    val=$(cat "${secret_path}")
    export "${var_name}=${val}"
}

ensure_secret JWT_SECRET jwt_secret
if [ -n "${SETUP_TOKEN_OPT}" ]; then
    export SETUP_BOOTSTRAP_TOKEN="${SETUP_TOKEN_OPT}"
    echo -n "${SETUP_TOKEN_OPT}" > "${SECRETS_DIR}/setup_bootstrap_token"
    chmod 600 "${SECRETS_DIR}/setup_bootstrap_token"
else
    ensure_secret SETUP_BOOTSTRAP_TOKEN setup_bootstrap_token
    bashio::log.info "Initial setup token (for first-run admin setup): ${SETUP_BOOTSTRAP_TOKEN}"
fi
ensure_secret EMAIL_ENCRYPTION_KEY email_encryption_key
ensure_secret MIGRATION_ENCRYPTION_KEY migration_encryption_key
ensure_secret BOOK_REQUEST_ENCRYPTION_KEY book_request_encryption_key
ensure_secret AI_ENCRYPTION_KEY ai_encryption_key

# ----------------------------------------------------------------------------
# Prepare Data & Library Directories
# ----------------------------------------------------------------------------
mkdir -p /data/covers /data/book-bucket "${BOOKS_PATH}"
chown node:node /data
chown -R node:node /data/covers /data/book-bucket
if [ "${BOOKS_PATH}" = "/data/books" ]; then
    chown -R node:node "${BOOKS_PATH}"
fi

# Point /books to configured books_path
if [ -L /books ]; then
    rm -f /books
elif [ -d /books ]; then
    rmdir /books 2>/dev/null || true
fi
if [ ! -e /books ]; then
    ln -s "${BOOKS_PATH}" /books
fi

# ----------------------------------------------------------------------------
# Database: Bundled PostgreSQL 18 + pgvector (default) or External database_url
# ----------------------------------------------------------------------------
PGDATA="/data/postgres"
BUNDLED_PG=false

if [ -z "${DATABASE_URL_OPT}" ]; then
    BUNDLED_PG=true
    mkdir -p /run/postgresql
    chown postgres:postgres /run/postgresql

    if [ ! -f "${PGDATA}/PG_VERSION" ]; then
        bashio::log.info "Initializing bundled PostgreSQL 18 in ${PGDATA}..."
        mkdir -p "${PGDATA}"
        chown -R postgres:postgres "${PGDATA}"
        chmod 700 "${PGDATA}"
        su -s /bin/sh postgres -c "initdb -D ${PGDATA} --encoding=UTF8 --locale=C" \
            || { bashio::log.error "initdb failed!"; exit 1; }
        su -s /bin/sh postgres -c "pg_ctl -D ${PGDATA} -w start" \
            || { bashio::log.error "initial PostgreSQL start failed!"; exit 1; }
        su -s /bin/sh postgres -c "createdb -U postgres bookorbit" \
            || { bashio::log.error "createdb bookorbit failed!"; exit 1; }
        su -s /bin/sh postgres -c "psql -U postgres -d bookorbit -c 'CREATE EXTENSION IF NOT EXISTS \"uuid-ossp\"; CREATE EXTENSION IF NOT EXISTS pg_trgm; CREATE EXTENSION IF NOT EXISTS vector;'" \
            || { bashio::log.error "creating PostgreSQL extensions failed!"; exit 1; }
        su -s /bin/sh postgres -c "pg_ctl -D ${PGDATA} stop"
    else
        bashio::log.info "PostgreSQL data directory exists, skipping init."
    fi

    chown -R postgres:postgres "${PGDATA}"
    chmod 700 "${PGDATA}"

    bashio::log.info "Starting bundled PostgreSQL 18..."
    su -s /bin/sh postgres -c "pg_ctl -D ${PGDATA} -w -l /var/log/postgresql.log start" \
        || { bashio::log.error "PostgreSQL failed to start!"; exit 1; }

    for i in $(seq 1 30); do
        if su -s /bin/sh postgres -c "pg_isready -q" 2>/dev/null; then
            break
        fi
        sleep 1
    done
    if ! su -s /bin/sh postgres -c "pg_isready -q" 2>/dev/null; then
        bashio::log.error "PostgreSQL failed to become ready!"
        exit 1
    fi

    su -s /bin/sh postgres -c "psql -tc \"SELECT 1 FROM pg_database WHERE datname = 'bookorbit'\" | grep -q 1" \
        || su -s /bin/sh postgres -c "createdb -U postgres bookorbit"
    su -s /bin/sh postgres -c "psql -U postgres -d bookorbit -c 'CREATE EXTENSION IF NOT EXISTS \"uuid-ossp\"; CREATE EXTENSION IF NOT EXISTS pg_trgm; CREATE EXTENSION IF NOT EXISTS vector;'" >/dev/null

    export DATABASE_URL="postgres://postgres@127.0.0.1:5432/bookorbit"
    bashio::log.info "Bundled PostgreSQL 18 (with pgvector) is ready."
else
    export DATABASE_URL="${DATABASE_URL_OPT}"
    bashio::log.info "Using external PostgreSQL database."
fi

# ----------------------------------------------------------------------------
# Runtime Environment & Handoff to Upstream Entrypoint
# ----------------------------------------------------------------------------
export NODE_ENV=production
export PORT=3000
export PUID=1000
export PGID=1000
export APP_DATA_PATH="/data"
export LIBRARY_BROWSE_ROOT="${BOOKS_PATH}"
export DISABLE_LOCAL_AUTH="${DISABLE_LOCAL_AUTH}"
export LOG_LEVEL="${LOG_LEVEL}"
# Disable upstream chown -R /data so /data/postgres remains owned by postgres
export BOOKORBIT_FIX_PERMISSIONS=false

if [ -n "${APP_URL_OPT}" ]; then
    export APP_URL="${APP_URL_OPT}"
    export CLIENT_URL="${APP_URL_OPT}"
else
    export APP_URL="http://localhost:3000"
    export CLIENT_URL="http://localhost:3000"
fi

bashio::log.info "Starting BookOrbit on port ${PORT}..."

cd /app
sh /app/entrypoint.sh &
APP_PID=$!

shutdown() {
    bashio::log.info "Stopping BookOrbit..."
    kill -TERM "${APP_PID}" 2>/dev/null || true
    wait "${APP_PID}" 2>/dev/null || true
    if [ "${BUNDLED_PG}" = "true" ]; then
        bashio::log.info "Stopping bundled PostgreSQL..."
        su -s /bin/sh postgres -c "pg_ctl -D ${PGDATA} -m fast stop" 2>/dev/null || true
    fi
}
trap shutdown TERM INT

wait "${APP_PID}"
EXIT_CODE=$?
if [ "${BUNDLED_PG}" = "true" ]; then
    su -s /bin/sh postgres -c "pg_ctl -D ${PGDATA} -m fast stop" 2>/dev/null || true
fi
exit "${EXIT_CODE}"
