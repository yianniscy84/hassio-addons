# Selkies Home Assistant Add-on

Low-latency HTML5 remote Linux desktop streamed to your browser via [**Selkies**](https://github.com/selkies-project/selkies), wrapping `ghcr.io/selkies-project/selkies/desktop`.

---

## ⚠️ First-Time Setup & Security

> **Change the default login credentials!**
> By default, HTTP Basic Auth is enabled with:
> - **Username:** `ubuntu`
> - **Password:** `changeme`
>
> Open the add-on **Configuration** tab in Home Assistant and set your own `basic_auth_user` and `password` before using or exposing the add-on.

### Accessing the Web UI (HTTPS Required)

- Open **`https://<your-ha-host>:8085/`** (clicking **Open Web UI** uses this URL).
- Selkies serves **HTTPS** by default (with a per-install self-signed certificate) because modern browsers require a secure context for WebCodecs, WebRTC, and Clipboard APIs on non-localhost origins.
- On your first visit, accept the browser's self-signed certificate warning.
- If you terminate TLS at a reverse proxy (Nginx Proxy Manager, Caddy, Traefik), set `enable_https: false` in the Configuration tab to serve plain HTTP on port `8085`.

---

## 📁 Persistence & Installing Apps

| Path inside Selkies | Location on Home Assistant | Persisted & Backed up by HA? |
| :--- | :--- | :--- |
| `/home/ubuntu` | `/data/home` | **Yes** (always included in add-on backups) |
| `/home/ubuntu/share` | `/share` | Shared HA folder (accessible via Samba / SSH) |

- **Built-in Apps Panel (`proot-apps`) & User-space Apps:** Apps installed via the Selkies sidebar **Apps** panel, AppImages (`APPIMAGE_EXTRACT_AND_RUN=1` is enabled), or binaries under `/home/ubuntu` persist in `/data/home` across restarts and updates.
- **System `apt` packages:** Can be installed in a terminal for the current session, but changes to `/usr`, `/etc`, and `/var/lib/dpkg` are ephemeral and reset when the container is recreated or updated.

---

## ⚙️ Configuration Options

| Option | Default | Description |
| :--- | :--- | :--- |
| `basic_auth_user` | `ubuntu` | Username for Selkies web login. |
| `password` | `changeme` | Password for Selkies web login and the `ubuntu` user. **Change this!** |
| `enable_https` | `true` | Serve HTTPS with a per-install self-signed certificate (`false` for HTTP behind a reverse proxy). |
| `mode` | `websockets` | Streaming transport (`websockets` or `webrtc`). |
| `enable_dual_mode` | `true` | Allow both WebSockets and WebRTC transports. |
| `wayland` | `false` | Use headless Wayland backend instead of X11. |
| `timezone` | `""` | Container timezone (e.g., `Europe/Athens`, `America/New_York`). |
| `disable_dev_shm_usage` | `true` | Sets Chromium `--disable-dev-shm-usage` flags/wrappers so browsers run reliably under HAOS's 64MB `/dev/shm` limit. |
