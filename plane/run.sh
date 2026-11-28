#!/usr/bin/with-contenv bashio
# ============================================================================
# Plane Home Assistant Add-on — Entry Script
# ============================================================================

set -e

CONFIG_FILE=/data/options.json

if [ ! -f "${CONFIG_FILE}" ]; then
    echo '{"domain_name":"homeassistant.local","database_url":"","redis_url":"","s3_endpoint_url":"","s3_bucket_name":"","s3_access_key":"","s3_secret_key":"","s3_region":"us-east-1","secret_key":"","live_server_secret_key":""}' > "${CONFIG_FILE}"
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
DOMAIN_NAME_OPT=$(bashio::config 'domain_name')
DATABASE_URL_OPT=$(bashio::config 'database_url')
REDIS_URL_OPT=$(bashio::config 'redis_url')
S3_ENDPOINT_OPT=$(bashio::config 's3_endpoint_url')
S3_BUCKET_OPT=$(bashio::config 's3_bucket_name')
S3_KEY_OPT=$(bashio::config 's3_access_key')
S3_SECRET_OPT=$(bashio::config 's3_secret_key')
S3_REGION_OPT=$(bashio::config 's3_region')
SECRET_KEY_OPT=$(bashio::config 'secret_key')
LIVE_KEY_OPT=$(bashio::config 'live_server_secret_key')

# ----------------------------------------------------------------------------
# 1. Domain & Ports
# ----------------------------------------------------------------------------
RAW_DOMAIN="${DOMAIN_NAME_OPT:-homeassistant.local}"

# Strip protocol or trailing path if user entered it
CLEAN_DOMAIN=$(echo "${RAW_DOMAIN}" | sed -e 's|^[^/]*//||' -e 's|/.*$||')

# DOMAIN_NAME must be a bare FQDN or IP (no ports) for Plane start.sh validation
if [[ "${CLEAN_DOMAIN}" == *:* ]]; then
    export DOMAIN_NAME="${CLEAN_DOMAIN%%:*}"
    EFFECTIVE_PORT="${CLEAN_DOMAIN##*:}"
else
    export DOMAIN_NAME="${CLEAN_DOMAIN}"
    # Automatically query the mapped host port from Supervisor (Network card), fallback to 8045
    DETECTED_PORT=$(bashio::addon.port "80" 2>/dev/null || true)
    EFFECTIVE_PORT="${DETECTED_PORT:-8045}"
fi

export APP_PROTOCOL="http"
export SITE_ADDRESS=":80"

# WEB_URL includes the port so frontend and API links resolve with the correct port
if [ -n "${EFFECTIVE_PORT}" ] && [ "${EFFECTIVE_PORT}" != "80" ] && [ "${EFFECTIVE_PORT}" != "443" ]; then
    export WEB_URL="${APP_PROTOCOL}://${DOMAIN_NAME}:${EFFECTIVE_PORT}"
else
    export WEB_URL="${APP_PROTOCOL}://${DOMAIN_NAME}"
fi

export NEXT_PUBLIC_API_BASE_URL="${WEB_URL}"
export NEXT_PUBLIC_APP_URL="${WEB_URL}"
export API_BASE_URL="${WEB_URL}"
export ADMIN_BASE_URL="${WEB_URL}/god-mode"
export CORS_ALLOWED_ORIGINS="${WEB_URL},${APP_PROTOCOL}://${DOMAIN_NAME}"
export CSRF_TRUSTED_ORIGINS="${WEB_URL},${APP_PROTOCOL}://${DOMAIN_NAME}"
export ENABLE_GOD_MODE="1"

# ----------------------------------------------------------------------------
# 2. Cryptographic Secrets Persistence
# ----------------------------------------------------------------------------
if [ -n "${SECRET_KEY_OPT}" ]; then
    export SECRET_KEY="${SECRET_KEY_OPT}"
else
    if [ ! -f "/data/plane_secret_key" ]; then
        openssl rand -hex 32 > /data/plane_secret_key
    fi
    export SECRET_KEY=$(cat /data/plane_secret_key)
fi

if [ -n "${LIVE_KEY_OPT}" ]; then
    export LIVE_SERVER_SECRET_KEY="${LIVE_KEY_OPT}"
else
    if [ ! -f "/data/plane_live_key" ]; then
        openssl rand -hex 32 > /data/plane_live_key
    fi
    export LIVE_SERVER_SECRET_KEY=$(cat /data/plane_live_key)
fi

# ----------------------------------------------------------------------------
# 3. PostgreSQL Database
# ----------------------------------------------------------------------------
if [ -n "${DATABASE_URL_OPT}" ]; then
    bashio::log.info "Using external PostgreSQL database"
    export DATABASE_URL="${DATABASE_URL_OPT}"
else
    bashio::log.info "Starting bundled PostgreSQL 16..."
    mkdir -p /data/postgres /run/postgresql
    chown -R postgres:postgres /data/postgres /run/postgresql

    if [ ! -s "/data/postgres/PG_VERSION" ]; then
        bashio::log.info "Initializing new PostgreSQL database cluster..."
        su - postgres -c "initdb -D /data/postgres"
    fi

    su - postgres -c "pg_ctl -D /data/postgres -l /data/postgres/logfile start"
    
    # Wait for PostgreSQL ready
    until su - postgres -c "pg_isready" >/dev/null 2>&1; do
        sleep 1
    done

    # Ensure plane database exists
    su - postgres -c "psql -tc \"SELECT 1 FROM pg_database WHERE datname = 'plane'\" | grep -q 1 || psql -c \"CREATE DATABASE plane;\""
    
    export DATABASE_URL="postgresql://postgres@127.0.0.1:5432/plane"
fi

# ----------------------------------------------------------------------------
# 4. Redis & Message Broker (Celery)
# ----------------------------------------------------------------------------
if [ -n "${REDIS_URL_OPT}" ]; then
    bashio::log.info "Using external Redis server"
    export REDIS_URL="${REDIS_URL_OPT}"
    export AMQP_URL="${REDIS_URL_OPT}"
else
    bashio::log.info "Starting bundled Redis server..."
    mkdir -p /data/redis
    redis-server --daemonize yes --dir /data/redis --bind 127.0.0.1 --port 6379
    export REDIS_URL="redis://127.0.0.1:6379/0"
    export AMQP_URL="redis://127.0.0.1:6379/1"
fi

# ----------------------------------------------------------------------------
# 5. Object Storage (S3 / MinIO)
# ----------------------------------------------------------------------------
if [ -n "${S3_ENDPOINT_OPT}" ]; then
    bashio::log.info "Using external S3 object storage: ${S3_ENDPOINT_OPT}"
    export AWS_REGION="${S3_REGION_OPT:-us-east-1}"
    export AWS_ACCESS_KEY_ID="${S3_KEY_OPT}"
    export AWS_SECRET_ACCESS_KEY="${S3_SECRET_OPT}"
    export AWS_S3_BUCKET_NAME="${S3_BUCKET_OPT:-plane-uploads}"
    export AWS_S3_ENDPOINT_URL="${S3_ENDPOINT_OPT}"
    export BUCKET_NAME="${AWS_S3_BUCKET_NAME}"
    export USE_MINIO="1"
else
    bashio::log.info "Starting bundled MinIO S3 object storage..."
    mkdir -p /data/minio/data/plane-uploads
    
    if [ ! -f "/data/minio_credentials" ]; then
        MINIO_USER="plane_admin"
        MINIO_PASS=$(openssl rand -hex 16)
        echo "MINIO_USER=${MINIO_USER}" > /data/minio_credentials
        echo "MINIO_PASS=${MINIO_PASS}" >> /data/minio_credentials
    fi
    source /data/minio_credentials

    MINIO_ROOT_USER="${MINIO_USER}" MINIO_ROOT_PASSWORD="${MINIO_PASS}" minio server /data/minio/data --address 127.0.0.1:9000 --quiet > /dev/null 2>&1 &
    
    export AWS_REGION="us-east-1"
    export AWS_ACCESS_KEY_ID="${MINIO_USER}"
    export AWS_SECRET_ACCESS_KEY="${MINIO_PASS}"
    export AWS_S3_BUCKET_NAME="plane-uploads"
    export AWS_S3_ENDPOINT_URL="http://127.0.0.1:9000"
    export BUCKET_NAME="plane-uploads"
    export USE_MINIO="1"
fi

# Ensure Caddy enforces trailing slash on /god-mode -> /god-mode/ and preserves hostport on reverse_proxy
for caddyfile in /app/proxy/Caddyfile /app/Caddyfile /etc/caddy/Caddyfile; do
    if [ -f "${caddyfile}" ]; then
        if ! grep -q "redir /god-mode /god-mode/" "${caddyfile}"; then
            sed -i 's|import plane_proxy|redir /god-mode /god-mode/ permanent\n    import plane_proxy|' "${caddyfile}" || true
        fi
        if ! grep -q "header_up X-Forwarded-Port" "${caddyfile}"; then
            sed -i 's|reverse_proxy /god-mode/\* admin:3000|reverse_proxy /god-mode/* admin:3000 {\n        header_up Host {http.request.header.Host}\n        header_up X-Forwarded-Host {http.request.header.Host}\n        header_up X-Forwarded-Port {http.request.port}\n    }|g' "${caddyfile}" || true
            sed -i 's|reverse_proxy /api/\* api:8000|reverse_proxy /api/* api:8000 {\n        header_up Host {http.request.header.Host}\n        header_up X-Forwarded-Host {http.request.header.Host}\n        header_up X-Forwarded-Port {http.request.port}\n    }|g' "${caddyfile}" || true
            sed -i 's|reverse_proxy /\* web:3000|reverse_proxy /* web:3000 {\n        header_up Host {http.request.header.Host}\n        header_up X-Forwarded-Host {http.request.header.Host}\n        header_up X-Forwarded-Port {http.request.port}\n    }|g' "${caddyfile}" || true
        fi
    fi
done

bashio::log.info "Plane initialization complete. Starting application services..."
cd /app
exec /app/start.sh
