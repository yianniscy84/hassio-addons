#!/usr/bin/with-contenv bashio
# ============================================================================
# Free Games Claimer Remaster Home Assistant Add-on - Entry Script
# ============================================================================

set -eo pipefail

CONFIG_FILE=/data/options.json

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_FILE}" ]; then
    echo '{"stores":"steam,epic,prime,gog","run_once":false,"run_on_startup":true,"scheduler_hours":12,"scheduler_fixed_times":"","scheduler_timezone":"","timezone":"","vnc_password":"","width":1280,"height":720,"show":true,"notify":"","discord_webhook":"","env_vars":[]}' > "${CONFIG_FILE}"
fi

# ----------------------------------------------------------------------------
# Persistent Data Directory (/data/fgc <-> /fgc/data)
# ----------------------------------------------------------------------------
mkdir -p /data/fgc/browser /data/fgc/screenshots
if [ ! -L /fgc/data ]; then
    rm -rf /fgc/data
    ln -s /data/fgc /fgc/data
fi

# Source optional user-supplied config.env inside /data/fgc if present
if [ -f /data/fgc/config.env ]; then
    bashio::log.info "Loading additional settings from /data/fgc/config.env"
    sed -i 's/\r$//' /data/fgc/config.env
    set -a
    # shellcheck source=/dev/null
    source /data/fgc/config.env
    set +a
fi

# ----------------------------------------------------------------------------
# Read Configuration Options
# ----------------------------------------------------------------------------
STORES_OPT=$(bashio::config 'stores')
RUN_ONCE_OPT=$(bashio::config 'run_once')
RUN_ON_STARTUP_OPT=$(bashio::config 'run_on_startup')
SCHEDULER_HOURS_OPT=$(bashio::config 'scheduler_hours')
SCHEDULER_FIXED_TIMES_OPT=$(bashio::config 'scheduler_fixed_times')
SCHEDULER_TIMEZONE_OPT=$(bashio::config 'scheduler_timezone')
TIMEZONE_OPT=$(bashio::config 'timezone')
VNC_PASSWORD_OPT=$(bashio::config 'vnc_password')
WIDTH_OPT=$(bashio::config 'width')
HEIGHT_OPT=$(bashio::config 'height')
SHOW_OPT=$(bashio::config 'show')
NOTIFY_OPT=$(bashio::config 'notify')
DISCORD_WEBHOOK_OPT=$(bashio::config 'discord_webhook')

# ----------------------------------------------------------------------------
# Core Environment Settings
# ----------------------------------------------------------------------------
export VNC_PORT="5900"
export NOVNC_PORT="7080"
export NOTIFY_UPDATES="${NOTIFY_UPDATES:-false}"

export STORES="${STORES_OPT:-steam,epic,prime,gog}"
export RUN_ON_STARTUP="${RUN_ON_STARTUP_OPT:-true}"
export SCHEDULER_HOURS="${SCHEDULER_HOURS_OPT:-12}"
export WIDTH="${WIDTH_OPT:-1280}"
export HEIGHT="${HEIGHT_OPT:-720}"

if [ "${SHOW_OPT:-true}" = "false" ]; then
    export SHOW="0"
else
    export SHOW="1"
fi

[ -n "${SCHEDULER_FIXED_TIMES_OPT}" ] && export SCHEDULER_FIXED_TIMES="${SCHEDULER_FIXED_TIMES_OPT}"
[ -n "${SCHEDULER_TIMEZONE_OPT}" ] && export SCHEDULER_TIMEZONE="${SCHEDULER_TIMEZONE_OPT}"
[ -n "${TIMEZONE_OPT}" ] && export TZ="${TIMEZONE_OPT}"
[ -n "${VNC_PASSWORD_OPT}" ] && export VNC_PASSWORD="${VNC_PASSWORD_OPT}"
[ -n "${NOTIFY_OPT}" ] && export NOTIFY="${NOTIFY_OPT}"
[ -n "${DISCORD_WEBHOOK_OPT}" ] && export DISCORD_WEBHOOK="${DISCORD_WEBHOOK_OPT}"

# ----------------------------------------------------------------------------
# Custom Environment Variables (env_vars option)
# ----------------------------------------------------------------------------
while IFS= read -r -d '' key && IFS= read -r -d '' val; do
    if [ -n "${key}" ]; then
        export "${key}=${val}"
    fi
done < <(python3 - "${CONFIG_FILE}" << 'EOF'
import json, sys
try:
    with open(sys.argv[1], encoding="utf-8") as f:
        data = json.load(f)
    for item in data.get("env_vars") or []:
        name = str(item.get("name") or "").strip()
        value = "" if item.get("value") is None else str(item.get("value"))
        if name:
            sys.stdout.buffer.write(name.encode("utf-8") + b"\0" + value.encode("utf-8") + b"\0")
except Exception:
    pass
EOF
)

# ----------------------------------------------------------------------------
# Start Application via Upstream Entrypoint
# ----------------------------------------------------------------------------
APP_CMD=(python3 /fgc/main.py)
if [ "${RUN_ONCE_OPT:-false}" = "true" ]; then
    APP_CMD+=(--once)
    bashio::log.info "Mode: single run (--once)"
else
    bashio::log.info "Mode: built-in scheduler (every ${SCHEDULER_HOURS}h)"
fi

bashio::log.info "Enabled stores: ${STORES}"
bashio::log.info "noVNC web UI: http://<host>:${NOVNC_PORT}/"

exec /usr/local/bin/docker-entrypoint.sh "${APP_CMD[@]}"
