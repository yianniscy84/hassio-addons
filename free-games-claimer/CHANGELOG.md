# Changelog

## 1.18-ha3

- Backport fail-closed Steam login check fix for upstream issue #116 so `VNC_LOGIN_TIMEOUT` holds properly instead of falsely reporting `Signed in as: unknown`.

## 1.18-ha2

- Added optional `vnc_login_timeout` (`VNC_LOGIN_TIMEOUT`) schema field (minimum `30` seconds, upstream default `180`) with UI translation.
- Relaxed `env_vars.name` schema from `match(^[A-Za-z0-9_]+$)` to `str` (`run.sh` trims whitespace) to avoid HA UI save errors on pasted names.

## 1.18-ha1

- Replaced the comma-separated `stores` list with intuitive per-store toggles (`enabled` checkbox) and grouped credential fields in the Home Assistant UI (`steam`, `epic`, `prime`, `gog`, `legacy`, `microsoft`, `ubisoft`, `aliexpress`, `unity`, `fab`, `itchio`, `fanatical`, `indiegala`, `alienware`).
- Added optional UI schema fields (shown under "Show unused optional configuration options"): `vnc_url`, `notify_skip_stores`, `epic.otp_codes`, `epic.mobile`, `epic.mobile_platforms`, `gog.newsletter`, and `aliexpress.min_coins`.
- Renamed `show` option to `show_browser` for clarity in the Home Assistant UI.
- Added `translations/en.yaml` with friendly field names and descriptions for every option and store.
- Trimmed empty default credentials from disabled stores so the default Configuration screen stays compact.
- Kept `env_vars` and optional `/data/fgc/config.env` for advanced or extra settings.

## 1.18-ha

- Initial Home Assistant OS add-on release packaging [P-Adamiec/Free-Games-Claimer-Remaster](https://github.com/P-Adamiec/Free-Games-Claimer-Remaster) `v1.18`.
- Wraps the official pre-built multi-arch image (`ghcr.io/p-adamiec/free-games-claimer-remaster:v1.18`) for `amd64` and `aarch64`.
- Direct host port mapping (`7080` for noVNC, `5900` for VNC) with `ingress: false`.
- Persists browser profiles, database, screenshots, and optional `config.env` in `/data/fgc` (symlinked from `/fgc/data`).
- Defaults to `stores: "steam,epic,prime,gog"`, `scheduler_hours: 12`, `run_on_startup: true`, `run_once: false`, and `NOTIFY_UPDATES=false`.
