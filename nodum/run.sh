#!/usr/bin/with-contenv bashio
set -euo pipefail

# ----------------------------------------------------------------------------
# Load add-on options
# ----------------------------------------------------------------------------
PUBLIC_URL="$(bashio::config 'public_url')"
EMAIL_VERIFICATION_REQUIRED="$(bashio::config 'email_verification_required')"
EMAIL_PROVIDERS="$(bashio::config 'email_providers')"
EMAIL_FROM_ADDRESS="$(bashio::config 'email_from_address')"
EMAIL_FROM_NAME="$(bashio::config 'email_from_name')"
SMTP_HOST="$(bashio::config 'smtp_host')"
SMTP_PORT="$(bashio::config 'smtp_port')"
SMTP_USERNAME="$(bashio::config 'smtp_username')"
SMTP_PASSWORD="$(bashio::config 'smtp_password')"
SMTP_STARTTLS="$(bashio::config 'smtp_starttls')"
SMTP_USE_SSL="$(bashio::config 'smtp_use_ssl')"
API_WORKERS="$(bashio::config 'api_workers')"
CELERY_CONCURRENCY="$(bashio::config 'celery_concurrency')"
LOG_LEVEL="$(bashio::config 'log_level')"
AI_ALLOW_PRIVATE_BASE_URLS="$(bashio::config 'ai_allow_private_base_urls')"
TIMEZONE="$(bashio::config 'timezone')"

PUBLIC_URL="${PUBLIC_URL%/}"
PUBLIC_URL="${PUBLIC_URL:-http://localhost:8088}"
API_WORKERS="${API_WORKERS:-2}"
CELERY_CONCURRENCY="${CELERY_CONCURRENCY:-2}"
LOG_LEVEL="${LOG_LEVEL:-INFO}"
EMAIL_VERIFICATION_REQUIRED="${EMAIL_VERIFICATION_REQUIRED:-false}"

if [ -n "${TIMEZONE}" ]; then
    export TZ="${TIMEZONE}"
fi

# ----------------------------------------------------------------------------
# Generate and persist strong secrets on first boot (required by prod checks)
# ----------------------------------------------------------------------------
SECRETS_FILE="/data/secrets.env"
mkdir -p /data/postgres /data/redis /data/redis-control /data/minio /run/postgresql

if [ ! -f "${SECRETS_FILE}" ]; then
    bashio::log.info "Generating persistent secrets in ${SECRETS_FILE}..."
    python3 - "${SECRETS_FILE}" << 'EOF'
import base64, os, secrets, sys
path = sys.argv[1]
fernet_key = base64.urlsafe_b64encode(os.urandom(32)).decode()
content = f"""POSTGRES_USER=nodum
POSTGRES_PASSWORD={secrets.token_urlsafe(24)}
POSTGRES_DB=nodum
MINIO_ROOT_USER=nodum_{secrets.token_hex(6)}
MINIO_ROOT_PASSWORD={secrets.token_urlsafe(24)}
SECRET_KEY={secrets.token_hex(32)}
JWT_SECRET_KEY={secrets.token_hex(32)}
AI_ENCRYPTION_KEY={fernet_key}
"""
with open(path, "w") as f:
    f.write(content)
os.chmod(path, 0o600)
EOF
fi

set -a
# shellcheck disable=SC1090
source "${SECRETS_FILE}"
set +a

# ----------------------------------------------------------------------------
# Export Nodum environment
# ----------------------------------------------------------------------------
export ENVIRONMENT="production"
export LOG_LEVEL
export POSTGRES_SERVER="127.0.0.1"
export POSTGRES_PORT="5432"
export REDIS_URL="redis://127.0.0.1:6379/0"
export REDIS_CONTROL_URL="redis://127.0.0.1:6380/0"
export CELERY_BROKER_URL="redis://127.0.0.1:6379/1"
export CELERY_RESULT_BACKEND="redis://127.0.0.1:6379/2"

export S3_ENDPOINT_URL="http://127.0.0.1:9000"
export S3_PUBLIC_URL="${PUBLIC_URL}/s3"
export S3_ACCESS_KEY="${MINIO_ROOT_USER}"
export S3_SECRET_KEY="${MINIO_ROOT_PASSWORD}"
export S3_BUCKET_NAME="nodum"
export S3_REGION="us-east-1"

export FRONTEND_BASE_URL="${PUBLIC_URL}"
export BACKEND_CORS_ORIGINS="${PUBLIC_URL}"
export TRUST_PROXY_HEADERS="true"
export TRUSTED_PROXY_HOPS="1"

export EMAIL_VERIFICATION_REQUIRED
export EMAIL_PROVIDERS="${EMAIL_PROVIDERS:-smtp}"
export EMAIL_FROM_ADDRESS="${EMAIL_FROM_ADDRESS:-noreply@localhost}"
export EMAIL_FROM_NAME="${EMAIL_FROM_NAME:-Nodum}"
export SMTP_HOST
export SMTP_PORT="${SMTP_PORT:-587}"
export SMTP_USERNAME
export SMTP_PASSWORD
export SMTP_STARTTLS="${SMTP_STARTTLS:-true}"
export SMTP_USE_SSL="${SMTP_USE_SSL:-false}"

export AI_ALLOW_PRIVATE_BASE_URLS="${AI_ALLOW_PRIVATE_BASE_URLS:-false}"

# ----------------------------------------------------------------------------
# Track background PIDs and handle graceful shutdown
# ----------------------------------------------------------------------------
PIDS=()
cleanup() {
    bashio::log.info "Shutting down Nodum services..."
    for pid in "${PIDS[@]}"; do
        kill -TERM "${pid}" 2>/dev/null || true
    done
    wait 2>/dev/null || true
    exit 0
}
trap cleanup SIGTERM SIGINT

# ----------------------------------------------------------------------------
# 1. Start PostgreSQL
# ----------------------------------------------------------------------------
PG_BIN="/usr/lib/postgresql/$(ls /usr/lib/postgresql | sort -V | tail -n1)/bin"
chown -R postgres:postgres /data/postgres /run/postgresql

if [ ! -s /data/postgres/PG_VERSION ]; then
    bashio::log.info "Initializing PostgreSQL data directory..."
    su - postgres -c "${PG_BIN}/initdb -D /data/postgres --encoding=UTF8 --locale=C.UTF-8"
fi

bashio::log.info "Starting PostgreSQL..."
su - postgres -c "${PG_BIN}/postgres -D /data/postgres -c listen_addresses=127.0.0.1 -c port=5432" &
PIDS+=($!)

for i in $(seq 1 30); do
    if su - postgres -c "pg_isready -h 127.0.0.1 -p 5432" >/dev/null 2>&1; then
        break
    fi
    sleep 1
done

su - postgres -c "psql -h 127.0.0.1 -p 5432 -tc \"SELECT 1 FROM pg_roles WHERE rolname='${POSTGRES_USER}'\"" | grep -q 1 \
    || su - postgres -c "psql -h 127.0.0.1 -p 5432 -c \"CREATE USER \\\"${POSTGRES_USER}\\\" WITH PASSWORD '${POSTGRES_PASSWORD}';\""
su - postgres -c "psql -h 127.0.0.1 -p 5432 -tc \"SELECT 1 FROM pg_database WHERE datname='${POSTGRES_DB}'\"" | grep -q 1 \
    || su - postgres -c "psql -h 127.0.0.1 -p 5432 -c \"CREATE DATABASE \\\"${POSTGRES_DB}\\\" OWNER \\\"${POSTGRES_USER}\\\";\""
su - postgres -c "psql -h 127.0.0.1 -p 5432 -d \"${POSTGRES_DB}\" -c \"CREATE EXTENSION IF NOT EXISTS vector;\"" >/dev/null 2>&1 || true

# ----------------------------------------------------------------------------
# 2. Start Redis (cache + control plane)
# ----------------------------------------------------------------------------
bashio::log.info "Starting Redis (cache on 6379, control on 6380)..."
redis-server --bind 127.0.0.1 --port 6379 --dir /data/redis --maxmemory 256mb --maxmemory-policy allkeys-lru --save "60 1" &
PIDS+=($!)

redis-server --bind 127.0.0.1 --port 6380 --dir /data/redis-control --maxmemory 128mb --maxmemory-policy noeviction --save "60 1" &
PIDS+=($!)

# ----------------------------------------------------------------------------
# 3. Start MinIO (S3 object storage)
# ----------------------------------------------------------------------------
bashio::log.info "Starting MinIO on 127.0.0.1:9000..."
minio server /data/minio --address "127.0.0.1:9000" --console-address "127.0.0.1:9001" &
PIDS+=($!)

# ----------------------------------------------------------------------------
# 4. Run database migrations
# ----------------------------------------------------------------------------
cd /app/back
bashio::log.info "Running Alembic migrations..."
/app/back/.venv/bin/alembic upgrade head

# ----------------------------------------------------------------------------
# 5. Start FastAPI backend, Celery worker, Celery beat, Next.js web, Nginx
# ----------------------------------------------------------------------------
bashio::log.info "Starting FastAPI backend (${API_WORKERS} workers)..."
/app/back/.venv/bin/uvicorn app.main:app \
    --host 127.0.0.1 \
    --port 8000 \
    --workers "${API_WORKERS}" \
    --timeout-graceful-shutdown 8 &
PIDS+=($!)

bashio::log.info "Starting Celery worker (concurrency ${CELERY_CONCURRENCY})..."
/app/back/.venv/bin/celery -A app.core.celery worker \
    --loglevel="${LOG_LEVEL,,}" \
    --concurrency="${CELERY_CONCURRENCY}" &
PIDS+=($!)

bashio::log.info "Starting Celery beat..."
/app/back/.venv/bin/celery -A app.core.celery beat \
    --loglevel="${LOG_LEVEL,,}" \
    --schedule=/data/celerybeat-schedule &
PIDS+=($!)

bashio::log.info "Starting Next.js frontend on 127.0.0.1:3000..."
cd /app/web
PORT=3000 HOSTNAME=127.0.0.1 node server.js &
PIDS+=($!)

bashio::log.info "Starting Nginx edge proxy on port 8088..."
nginx -g "daemon off;" &
PIDS+=($!)

wait -n "${PIDS[@]}"
EXIT_CODE=$?
bashio::log.error "A Nodum service exited unexpectedly with status ${EXIT_CODE}."
cleanup
