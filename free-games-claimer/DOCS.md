# Free Games Claimer Documentation

## Overview

This add-on runs [P-Adamiec/Free-Games-Claimer-Remaster](https://github.com/P-Adamiec/Free-Games-Claimer-Remaster) on Home Assistant OS using the official pre-built multi-arch image (`amd64` and `aarch64`).

- **Web UI (noVNC):** `http://<home-assistant-host>:7080/`
- **VNC Port (optional):** `5900`
- **Persistent Data:** `/data/fgc` (symlinked to `/fgc/data`, included in Home Assistant backups)

## Security Note

> **Set `vnc_password` if your LAN is untrusted.** When `vnc_password` is left empty, anyone who can reach port `7080` or `5900` can view and interact with the signed-in browser session.

## Configuration Options

| Option | Default | Description |
| :--- | :--- | :--- |
| `stores` | `"steam,epic,prime,gog"` | Comma-separated list of stores to claim (`steam`, `epic`, `prime`, `gog`, `microsoft`, `ubisoft`, `aliexpress`, `legacy`, `fab`, `unity`, etc.). |
| `run_once` | `false` | When `true`, runs one claim pass (`--once`) and exits. Keep `false` to use the built-in scheduler and keep noVNC online. |
| `run_on_startup` | `true` | Run a claiming pass immediately when the add-on starts. |
| `scheduler_hours` | `12` | Interval in hours between runs (`0` disables interval runs). |
| `scheduler_fixed_times` | `""` | Optional comma-separated 24-hour times (e.g. `"17:00,21:30"`). |
| `scheduler_timezone` | `""` | Optional IANA timezone for `scheduler_fixed_times` (e.g. `"Europe/Athens"`). |
| `timezone` | `""` | Optional container timezone (`TZ`). |
| `vnc_password` | `""` | Password for noVNC/VNC access. Leave empty for no password. |
| `width` / `height` | `1280` / `720` | Virtual display resolution for Chrome/Chromium. |
| `show` | `true` | Show the browser window inside VNC (`false` runs headless). |
| `notify` | `""` | Comma-separated Apprise URLs (e.g. `tgram://...`, `ntfy://...`). |
| `discord_webhook` | `""` | Optional Discord webhook URL for claim summaries and alerts. |
| `env_vars` | `[]` | List of `{name, value}` pairs passed through as environment variables (for example `EG_EMAIL`, `EG_PASSWORD`, `EG_OTP_KEY`, `PG_EMAIL`, `GOG_EMAIL`, `STEAM_USERNAME`). |

### Optional `config.env` File

If you prefer managing credentials in a file, create `/data/fgc/config.env` inside the container. It is automatically sourced on startup before add-on options are exported.

## First-Time Login

1. Start the add-on and open `http://<home-assistant-host>:7080/`.
2. When a store prompts for login, 2FA, or a captcha, complete it directly in the browser window inside noVNC.
3. Session cookies and the Chromium profile are saved in `/data/fgc/browser` and persist across restarts and updates.

## Notes

- Update notifications (`NOTIFY_UPDATES`) are disabled by default because updates are delivered through the Home Assistant Add-on Store.
- Backup mode is set to `cold` so SQLite (`fgc.db`) and Chromium profile databases are snapshotted cleanly.
