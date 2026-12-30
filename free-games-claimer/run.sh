#!/usr/bin/with-contenv bashio
# ============================================================================
# Free Games Claimer Remaster Home Assistant Add-on - Entry Script
# ============================================================================

set -eo pipefail

CONFIG_FILE=/data/options.json

# Seed default options if missing (standalone / non-HA testing)
if [ ! -f "${CONFIG_FILE}" ]; then
    echo '{"run_once":false,"run_on_startup":true,"scheduler_hours":12,"scheduler_fixed_times":"","scheduler_timezone":"","timezone":"","vnc_password":"","width":1280,"height":720,"show_browser":true,"notify":"","discord_webhook":"","steam":{"enabled":true},"epic":{"enabled":true},"prime":{"enabled":true},"gog":{"enabled":true},"env_vars":[]}' > "${CONFIG_FILE}"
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
# Read Core Options
# ----------------------------------------------------------------------------
RUN_ONCE_OPT=$(bashio::config 'run_once')
RUN_ON_STARTUP_OPT=$(bashio::config 'run_on_startup')
SCHEDULER_HOURS_OPT=$(bashio::config 'scheduler_hours')
SCHEDULER_FIXED_TIMES_OPT=$(bashio::config 'scheduler_fixed_times')
SCHEDULER_TIMEZONE_OPT=$(bashio::config 'scheduler_timezone')
TIMEZONE_OPT=$(bashio::config 'timezone')
VNC_PASSWORD_OPT=$(bashio::config 'vnc_password')
VNC_LOGIN_TIMEOUT_OPT=$(bashio::config 'vnc_login_timeout')
VNC_URL_OPT=$(bashio::config 'vnc_url')
WIDTH_OPT=$(bashio::config 'width')
HEIGHT_OPT=$(bashio::config 'height')
SHOW_OPT=$(bashio::config 'show_browser')
NOTIFY_OPT=$(bashio::config 'notify')
DISCORD_WEBHOOK_OPT=$(bashio::config 'discord_webhook')
NOTIFY_SKIP_STORES_OPT=$(bashio::config 'notify_skip_stores')

# ----------------------------------------------------------------------------
# Core Environment Settings
# ----------------------------------------------------------------------------
export VNC_PORT="5900"
export NOVNC_PORT="7080"
export NOTIFY_UPDATES="${NOTIFY_UPDATES:-false}"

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
[ -n "${VNC_LOGIN_TIMEOUT_OPT}" ] && export VNC_LOGIN_TIMEOUT="${VNC_LOGIN_TIMEOUT_OPT}"
[ -n "${VNC_URL_OPT}" ] && export VNC_URL="${VNC_URL_OPT}"
[ -n "${NOTIFY_OPT}" ] && export NOTIFY="${NOTIFY_OPT}"
[ -n "${DISCORD_WEBHOOK_OPT}" ] && export DISCORD_WEBHOOK="${DISCORD_WEBHOOK_OPT}"
[ -n "${NOTIFY_SKIP_STORES_OPT}" ] && export NOTIFY_SKIP_STORES="${NOTIFY_SKIP_STORES_OPT}"

# ----------------------------------------------------------------------------
# Per-Store Toggles & Credentials + Custom env_vars
# ----------------------------------------------------------------------------
while IFS= read -r -d '' key && IFS= read -r -d '' val; do
    if [ -n "${key}" ]; then
        export "${key}=${val}"
    fi
done < <(python3 - "${CONFIG_FILE}" << 'EOF'
import json, sys

STORE_ENV_MAP = {
    "steam": {"username": "STEAM_USERNAME", "password": "STEAM_PASSWORD"},
    "epic": {
        "email": "EG_EMAIL",
        "password": "EG_PASSWORD",
        "otp_key": "EG_OTP_KEY",
        "otp_codes": "EG_OTP_CODES",
        "parental_pin": "EG_PARENTALPIN",
        "mobile": "EG_MOBILE",
        "mobile_platforms": "EG_MOBILE_PLATFORMS",
    },
    "prime": {"email": "PG_EMAIL", "password": "PG_PASSWORD", "otp_key": "PG_OTP_KEY"},
    "gog": {
        "email": "GOG_EMAIL",
        "password": "GOG_PASSWORD",
        "otp_key": "GOG_OTP_KEY",
        "newsletter": "GOG_NEWSLETTER",
    },
    "legacy": {"email": "LG_EMAIL", "password": "LG_PASSWORD"},
    "microsoft": {"email": "MS_EMAIL", "password": "MS_PASSWORD", "otp_key": "MS_OTP_KEY"},
    "ubisoft": {"email": "UBI_EMAIL", "password": "UBI_PASSWORD", "otp_key": "UBI_OTP_KEY"},
    "aliexpress": {"email": "AE_EMAIL", "password": "AE_PASSWORD", "min_coins": "AE_MIN_COINS"},
    "unity": {"email": "UNITY_EMAIL", "password": "UNITY_PASSWORD"},
    "fab": {},
    "itchio": {},
    "fanatical": {"email": "FANATICAL_EMAIL", "password": "FANATICAL_PASSWORD"},
    "indiegala": {},
    "alienware": {},
}

def emit(k, v):
    if isinstance(v, bool):
        v = str(v).lower()
    sys.stdout.buffer.write(k.encode("utf-8") + b"\0" + str(v).encode("utf-8") + b"\0")

try:
    with open(sys.argv[1], encoding="utf-8") as f:
        data = json.load(f)

    enabled = []
    for store, field_map in STORE_ENV_MAP.items():
        cfg = data.get(store)
        if isinstance(cfg, dict):
            if cfg.get("enabled"):
                enabled.append(store)
            for field, env_name in field_map.items():
                val = cfg.get(field)
                if val is not None and str(val) != "":
                    emit(env_name, val)

    if enabled:
        emit("STORES", ",".join(enabled))

    for item in data.get("env_vars") or []:
        name = str(item.get("name") or "").strip()
        value = "" if item.get("value") is None else str(item.get("value"))
        if name:
            emit(name, value)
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

bashio::log.info "Enabled stores: ${STORES:-none}"
bashio::log.info "noVNC web UI: http://<host>:${NOVNC_PORT}/"

exec /usr/local/bin/docker-entrypoint.sh "${APP_CMD[@]}"
