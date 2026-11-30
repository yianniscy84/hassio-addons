# Home Assistant Add-on: Trilium — Documentation

[Trilium](https://github.com/TriliumNext/Trilium) is a hierarchical note-taking application: notes live in a tree, and each note can be rich text, Markdown, code, a canvas/diagram, a saved search, or a rendered collection of its children. This add-on packages the official TriliumNext server image as a Home Assistant OS add-on.

---

## Table of Contents

1. [Initial Setup & First Login](#initial-setup--first-login)
2. [Data Storage & Persistence](#data-storage--persistence)
3. [Configuration Options](#configuration-options)
4. [ETAPI & Automation](#etapi--automation)
5. [Desktop, Mobile & Sync](#desktop-mobile--sync)
6. [Reverse Proxy & Remote Access](#reverse-proxy--remote-access)
7. [Backups](#backups)
8. [Troubleshooting](#troubleshooting)

---

## Initial Setup & First Login

1. Start the add-on from the Home Assistant Add-on Store.
2. Open the web interface at `http://<your-ha-ip>:<host-port>/`.
3. On first launch Trilium creates its database and asks you to set a password for the built-in user. The username is `trilium`.
4. Pick a strong password and store it safely — it is the only credential for the web UI and for desktop/mobile sync clients. There is no password reset without a backup of the data directory.
5. After logging in you land on the note tree. The "Trilium User Guide" note is a good starting point.

> The add-on runs the standard single-user Trilium server. Every browser session and sync client shares the same note tree and the same `trilium` account.

---

## Data Storage & Persistence

Everything Trilium writes lives under `/data/trilium-data`, which Home Assistant persists and includes in snapshots:

| Path | Contents |
| :--- | :--- |
| `/data/trilium-data/document.db` | Main SQLite database (notes, attributes, revisions) |
| `/data/trilium-data/config.ini` | Generated configuration file |
| `/data/trilium-data/backup/` | Trilium's own daily database backups |
| `/data/trilium-data/log/` | Application logs |
| `/data/trilium-data/resources/` | Uploaded images and files |
| `/data/trilium-data/session_secret.txt` | Secret used to sign session cookies |

The directory is owned by UID/GID `1000` because Trilium drops privileges to the `node` user inside the container. Do not change ownership of `/data/trilium-data`; if it is wrong the server refuses to start and prints the expected `chown` command in the log.

---

## Configuration Options

| Option | Default | Description |
| :--- | :--- | :--- |
| `instance_name` | *(empty)* | Display name for this instance. Shown in the browser tab, the login page, and the Trilium client. |
| `timezone` | *(empty)* | IANA timezone for log timestamps, e.g. `Europe/Berlin`. Leave empty to use the container default (UTC). |
| `log_retention_days` | `90` | Number of days of rotated log files to keep before they are deleted. |
| `read_only` | `false` | Start Trilium in read-only mode: the tree and notes can be browsed, but nothing can be modified. Useful while restoring or auditing a database. |
| `trusted_reverse_proxy` | *(empty)* | Trust `X-Forwarded-*` headers. Set to `loopback`, `linklocal`, `uniquelocal`, a specific proxy IP, a CIDR, or a comma-separated list, when a reverse proxy sits in front of the add-on. Leave empty to trust nothing. Required for correct client IPs in the log and for secure-cookie handling behind HTTPS termination. |
| `TRILIUM_SECURITY_BACKEND_SCRIPTING_ENABLED` | `false` | Enable backend server-side script execution (`api.runOnBackend()`, Node.js `child_process`, and filesystem access). Keep disabled unless you trust all users with admin-level server access. |
| `TRILIUM_SECURITY_SQL_CONSOLE_ENABLED` | `false` | Enable SQL console execution and direct raw SQL queries against the SQLite database from scripts. |

Options are applied as upstream environment variables (`TRILIUM_GENERAL_INSTANCENAME`, `TRILIUM_GENERAL_READONLY`, `TRILIUM_NETWORK_TRUSTEDREVERSEPROXY`, `TRILIUM_LOGGING_RETENTIONDAYS`, `TRILIUM_SECURITY_BACKEND_SCRIPTING_ENABLED`, `TRILIUM_SECURITY_SQL_CONSOLE_ENABLED`, `TZ`). Environment variables take precedence over `config.ini`, so a value set here wins over a manual edit of that file.

Anything not exposed as an option can still be configured by editing `/data/trilium-data/config.ini` (see the [upstream configuration reference](https://docs.triliumnotes.org/user-guide/advanced-usage/configuration)). The file is created on first start and is not overwritten afterwards.

> **Do not set `port` in `config.ini`.** The add-on pins `TRILIUM_NETWORK_PORT=8080`, which overrides the file and must match the container port in the add-on manifest.

---

## ETAPI & Automation

Trilium ships a REST API called **ETAPI** for reading and writing notes from scripts and automations:

- **Base URL:** `http://<your-ha-ip>:<host-port>/etapi`
- **Authentication:** create a token in the web UI under **Options → ETAPI → Create new ETAPI token**, then send it as `Authorization: <token>`.
- **Reference:** [ETAPI documentation](https://docs.triliumnotes.org/user-guide/advanced-usage/etapi)

Example — list the root children:

```bash
curl -H "Authorization: <your-token>" \
  "http://homeassistant.local:<host-port>/etapi/notes/root"
```

A Home Assistant `rest_command` works the same way:

```yaml
rest_command:
  trilium_add_note:
    url: "http://<your-ha-ip>:<host-port>/etapi/create-note"
    method: POST
    headers:
      Authorization: !secret trilium_etapi_token
      Content-Type: application/json
    payload: >-
      {"parentNoteId":"root","title":"{{ title }}","type":"text","content":"{{ content }}"}
```

> Keep ETAPI tokens out of configuration files that end up in snapshots, or use `secrets.yaml`. Any token grants full read/write access to your notes.

---

## Desktop, Mobile & Sync

Trilium desktop and mobile clients can use this add-on as their sync server, so the same tree is available offline:

1. In the client, open **Options → Sync**.
2. Set **Server instance address** to `http://<your-ha-ip>:<host-port>`.
3. Enter the `trilium` username and the password you set on first login.
4. Choose the sync direction (client → server on first setup, then two-way).

The web UI at port `8081` is the server itself — there is no separate client to install on the Home Assistant host.

---

## Reverse Proxy & Remote Access

Trilium speaks plain HTTP on port `8081` inside your network. If you expose it through a reverse proxy (Nginx Proxy Manager, Traefik, Caddy, or the Home Assistant proxy):

1. Terminate TLS at the proxy and forward to `<ha-host>:<host-port>`.
2. Set `trusted_reverse_proxy` to `loopback`, `uniquelocal`, or the proxy IP/subnet so Trilium trusts the forwarded protocol and client address.
3. Pass the usual headers:

```nginx
location / {
    proxy_pass http://<ha-host>:<host-port>;
    proxy_set_header Host $host;
    proxy_set_header X-Real-IP $remote_addr;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_http_version 1.1;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection "upgrade";
}
```

Without `trusted_reverse_proxy` Trilium ignores the forwarded headers, which can cause login redirect loops or insecure-cookie warnings when the public URL is HTTPS.

> Trilium is not exposed publicly by the add-on. Exposing note data to the internet is your decision — put authentication and TLS in front of it, and keep regular backups.

---

## Backups

Two independent layers protect your notes:

1. **Trilium's own backups** — a daily copy of `document.db` in `/data/trilium-data/backup`. The schedule and retention are configured in the web UI under **Options → Backup**. These are plain database copies; keep them if you want a quick rollback.
2. **Home Assistant snapshots** — the add-on declares `backup: cold`, so `/data` (including the database and Trilium's backups) is captured by regular HA snapshots.

For an extra copy outside the HA host, download a backup from **Options → Backup** in the web UI, or copy `/data/trilium-data/backup` from a snapshot.

Restoring: stop the add-on, replace `/data/trilium-data/document.db` with the backup copy, and start the add-on again. Remove any leftover `document.db-wal` / `document.db-shm` files first.

---

## Troubleshooting

### The add-on starts but the web UI does not load

Check the add-on log. If it ends with a message about the data directory being unusable, ownership is wrong:

```
Trilium cannot start because it cannot use some of the files in its data directory, /data/trilium-data.
```

Fix it by recreating the directory with the expected owner (the add-on does this on every start, so this normally only happens after manual file changes):

```bash
chown -R 1000:1000 /data/trilium-data
```

### Port 8081 is already in use

The add-on maps container port `8080` to host port `8081`. If another service already uses `8081`, change the host side of the mapping in the add-on **Network** settings (for example `8082`). The web UI link and watchdog follow the configured port automatically.

### Login redirects in a loop behind a proxy

Set `trusted_reverse_proxy` to `loopback`, `uniquelocal`, or the proxy IP and make sure the proxy sends `X-Forwarded-Proto`. Trilium only issues secure cookies when it knows the original request was HTTPS.

### Forgot the password

There is no built-in reset. Restore `document.db` from a backup taken while you still had access, or start from an empty data directory (move `/data/trilium-data` aside) and set a new password — the old notes are then only recoverable from a backup.

### Notes are not syncing to the desktop client

Confirm the client points at `http://<ha-ip>:<host-port>` (not `https` unless you terminate TLS yourself) and that the add-on log shows requests from the client. A proxy that strips WebSocket upgrade headers will break live sync.

---

## Upstream Documentation

- Project: <https://github.com/TriliumNext/Trilium>
- User guide: <https://docs.triliumnotes.org/>
- Docker installation: <https://docs.triliumnotes.org/user-guide/setup/server/installation/docker>
- Configuration reference: <https://docs.triliumnotes.org/user-guide/advanced-usage/configuration>
- ETAPI: <https://docs.triliumnotes.org/user-guide/advanced-usage/etapi>
