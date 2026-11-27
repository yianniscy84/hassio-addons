# Home Assistant OS Addons (`hassio-addons`)

Multi-addon repository providing Home Assistant OS (HAOS) add-ons. HAOS builds add-ons directly from source upon version bumps detected in `config.yaml`.

Repository URL: `https://github.com/yianniscy84/hassio-addons`

---

## Add-on Catalog

| Addon Directory | Type | Slug | Upstream Project | Web / Ingress | MCP Port | Direct Port | Base Stack |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| [`securo/`](securo/) | Production | `securo` | `securo-finance/securo` | No Ingress (port 8080) | 8765 | 8080 | Python 3.12 (FastAPI), React, PG 16, Redis, Celery, Alpine |
| [`omniroute/`](omniroute/) | Production | `omniroute` | `diegosouzapw/OmniRoute` | No Ingress | — | 20128 | Node.js (upstream image), Redis, Debian (direct access) |
| [`memos/`](memos/) | Production | `memos` | `usememos/memos` | No Ingress (port 5230) | — | 5230 | Go (upstream image), SQLite/PostgreSQL, Alpine (direct access) |
| [`blinko/`](blinko/) | Production | `blinko` | `blinkospace/blinko` | No Ingress (port 1111) | — | 1111 | Node.js (upstream image), bundled PostgreSQL, Alpine (direct access) |
| [`freellmapi/`](freellmapi/) | Production | `freellmapi` | `tashfeenahmed/freellmapi` | No Ingress | Direct (/mcp) | 3001 | Node.js 24 (upstream image), SQLite, Debian (direct access) |
| [`shoutrrr/`](shoutrrr/) | Production | `shoutrrr` | `coollabsio/shoutrrr` | No Ingress (port 8080) | 8080 | 8080 | PHP 8.5 / Laravel 13 / Octane-FrankenPHP (upstream image), SQLite, Debian (direct access) |
| [`postiz/`](postiz/) | Production | `postiz` | `gitroomhq/postiz-app` | No Ingress (port 5000) | Direct (/mcp) | 5000 | Node.js 22 (NestJS/Next.js upstream image), bundled PG 15 & Redis, Debian (direct access) |
| [`vaultwarden/`](vaultwarden/) | Production | `vaultwarden` | `dani-garcia/vaultwarden` | No Ingress (port 8000) | — | 8000 | Rust / Rocket (upstream alpine image), SQLite/PostgreSQL/MySQL, Alpine (direct access) |

---

## Essential Commands

> **Important:** Run Docker commands from within the specific target add-on directory. Dockerfile build context is the add-on folder (e.g. `cd securo && docker build ...`).

### Local Smoke Tests

```bash
# Securo (from securo/)
cd securo
docker build -t securo-addon .
docker run -d --name securo-smoke -p 8080:80 -p 8765:8765 -v securo-data:/data securo-addon
# Access UI: http://localhost:8080 | MCP: http://localhost:8765/mcp

# OmniRoute (from omniroute/)
cd omniroute
docker build -t omniroute-addon .
docker run -d --name omniroute-smoke -p 20128:20128 -v omniroute-data:/data omniroute-addon
# Access UI & API: http://localhost:20128

# Memos (from memos/)
cd memos
docker build -t memos-addon .
docker run -d --name memos-smoke -p 5230:5230 -v memos-data:/data memos-addon
# Access UI: http://localhost:5230

# Blinko (from blinko/)
cd blinko
docker build -t blinko-addon .
docker run -d --name blinko-smoke -p 1111:1111 -v blinko-data:/data blinko-addon
# Access UI: http://localhost:1111

# FreeLLMAPI (from freellmapi/)
cd freellmapi
docker build -t freellmapi-addon .
docker run -d --name freellmapi-smoke -p 3001:3001 -v freellmapi-data:/data freellmapi-addon
# Access UI & API: http://localhost:3001 | MCP: http://localhost:3001/mcp

# Shoutrrr (from shoutrrr/)
cd shoutrrr
docker build -t shoutrrr-addon .
docker run -d --name shoutrrr-smoke -p 8080:8080 -v shoutrrr-data:/data shoutrrr-addon
# Access UI: http://localhost:8080 | Health: /up | MCP: http://localhost:8080/mcp

# Postiz (from postiz/)
cd postiz
docker build -t postiz-addon .
docker run -d --name postiz-smoke -p 5000:5000 -v postiz-data:/data postiz-addon
# Access UI: http://localhost:5000 | API: http://localhost:5000/api

# Vaultwarden (from vaultwarden/)
cd vaultwarden
docker build -t vaultwarden-addon .
docker run -d --name vaultwarden-smoke -p 8000:8000 -v vaultwarden-data:/data vaultwarden-addon
# Access UI: http://localhost:8000 | Health: /alive
```

---

## Architecture & Add-on Quirks

### Securo (Python 3.12 / Alpine)
- **Dependency Management:** No `requirements.txt`. Lockfile is `backend/uv.lock` generated via `uv export --frozen --no-emit-project`.
- **Alpine / Musl Constraints:** Packages require musllinux wheels. `onnxruntime` (`fastembed`) lacks musl wheels and is excluded from `backend/pyproject.toml`. Default embeddings use `ollama` or OpenAI compatibility.
- **No Ingress:** Runs on direct port 8080. `frontend/` is 100% vanilla upstream code without Ingress pathing modifications.
- **Database & Extensions:** PostgreSQL 16 at `/data/postgres`. Requires `postgresql16-contrib` (`pgcrypto`) and compiled `pgvector`. Migrations run via `alembic upgrade head` on startup in `run.sh`.
- **Background Tasks:** Redis is ephemeral cache/broker. Celery runs as background worker/beat inside the container.
- **Configuration & Bashio:** Options are parsed from `/data/options.json` via `bashio`. Shebang must remain `#!/usr/bin/with-contenv bashio`.

### OmniRoute (Node.js / Debian)
- **Upstream Base Image:** Extends `diegosouzapw/omniroute:latest`. No source build.
- **Runtime Stack:** Adds `redis-server`, `curl`, `tzdata`, `python3`.
- **Entrypoint (`run.sh`):** Boots Redis → OmniRoute (`node dev/run-standalone.mjs`). Runs standalone on direct port 20128 without Nginx/Ingress.
- **Persistent Secrets:** Stored at `/data/jwt_secret` and `/data/api_key_secret`.

### Memos (Go / Alpine)
- **Upstream Base Image:** Extends `neosmemo/memos:26.11.0` (pinned tag). No source build.
- **Entrypoint (`run.sh`):** Applies options → optional PostgreSQL `CREATE DATABASE` → re-enters the upstream `entrypoint.sh`, which fixes ownership and drops to UID 10001 via `su-exec` before exec'ing the memos binary.
- **No Ingress:** Upstream has no base-path support (`usememos/memos#3781`); direct port 5230 only.
- **Data:** `MEMOS_DATA=/data` (SQLite DB + attachments). External databases are reached via internal DNS `{REPO}-{SLUG}` (see `memos/DOCS.md`).

### Blinko (Node.js / Alpine)
- **Upstream Base Image:** Extends `blinkospace/blinko:1.8.9` (pinned tag). No source build. Runs as root; `dumb-init` is upstream's PID 1 but is replaced by `run.sh`.
- **Bundled PostgreSQL:** Default DB lives in `/data/postgres` (initdb → pg_ctl → pg_isready wait → trap cleanup, mirroring securo). Override with the `db_url` option for an external server (auto `CREATE DATABASE` via python3 DSN parse + psql).
- **Entrypoint (`run.sh`):** Options → generate `/data/nextauth_secret` → start/verify DB → `npx prisma migrate deploy` + `seed.js` (replicates upstream `start.sh` with error handling) → `node server/index.js` with SIGTERM trap.
- **No Ingress:** Direct port 1111 only. Arch: amd64 + aarch64 (upstream ships no armv7).
- **Storage:** `/app/.blinko` is a symlink into `/data/.blinko` so attachments land in snapshots. On sync, re-check upstream `start.sh` for new steps.

### FreeLLMAPI (Node.js / Debian)
- **Upstream Base Image:** Extends `ghcr.io/tashfeenahmed/freellmapi:v0.16.19` (pinned tag). No source build.
- **Runtime Stack:** Adds `bash`, `curl`, `python3`, `tzdata`.
- **Entrypoint (`run.sh`):** Applies options → auto-generates AES-256 encryption key at `/data/.encryption_key` (or uses configured option) → symlinks `/app/server/data` to `/data` → drops privileges to UID `node` via `setpriv` before running `node server/dist/index.js`.
- **No Ingress:** Direct port 3001 only (dashboard, `/v1` APIs, `/mcp`). Arch: amd64 + aarch64.
- **Data:** `/data/freeapi.db` (SQLite) + backups and secrets in `/data`.

### Shoutrrr (PHP 8.5 / Laravel 13 / Debian)
- **Upstream Base Image:** Extends `ghcr.io/coollabsio/shoutrrr:1.5.8` (pinned tag). No source build.
- **Runtime Stack:** Upstream image is PHP 8.5 + Octane/FrankenPHP with supervisord. Add-on adds `jq`, `curl`, `tzdata`.
- **Entrypoint (`run.sh`):** Applies options → persists `/var/www/html/storage` → `/data/storage` and `/var/www/html/database/sqlite` → `/data/sqlite` (first boot copies the image skeleton) → APP_KEY from option, `/data/app_key`, or generated → chowns `/data` subtrees to `www-data` → hands off to `docker-php-serversideup-entrypoint /usr/local/bin/supervisor-start.sh`.
- **Privilege model:** supervisord stays PID 1 as root (a process that dropped to `www-data` cannot re-open `/dev/fd/1`), and every `[program:*]` section is patched at build time with `user=www-data`. `supervisor-start.sh` re-chowns the files the root-run init scripts created, then execs supervisord.
- **Startup automation:** The upstream serversideup entrypoint runs `storage:link`, `artisan migrate --force`, and `artisan optimize` on every boot; do not re-implement these in `run.sh`.
- **Supervised processes:** octane (8080), queue worker (`QUEUE_WORKER_COUNT`, keep 1 on SQLite), scheduler, SSR (off). Losing the worker/scheduler stops scheduled publishing and polling.
- **No Ingress:** Laravel/Inertia has no base-path support; direct port 8080 only. Arch: amd64 + aarch64.
- **Data:** `/data/sqlite/database.sqlite`, `/data/storage` (media, logs, Passport keys), `/data/app_key`. Upstream allows 1 GiB video uploads, so snapshots can be large.
- **On sync:** Re-check upstream `Dockerfile`, `docker/entrypoint.d/`, `docker/supervisord.conf`, and `.env.example.prod` for new start-up steps or required env.

### Postiz (Node.js 22 / Debian)
- **Upstream Base Image:** Extends `ghcr.io/gitroomhq/postiz-app:v2.25.3` (pinned tag). No source build.
- **Runtime Stack:** Adds `postgresql`, `postgresql-contrib`, `redis-server`, `curl`, `python3`, `tzdata`, `bash`.
- **Bundled Stack:** Embedded PostgreSQL 15 in `/data/postgres` and Redis on `127.0.0.1:6379`. Overridable via `db_url` and `redis_url`.
- **Entrypoint (`run.sh`):** Applies options → auto-generates `JWT_SECRET` in `/data/jwt_secret` → ensures `/data/uploads` symlinked to `/uploads` → starts PostgreSQL & Redis → boots Nginx proxy (5000) → `pnpm run pm2` (runs `prisma-db-push` and starts backend, frontend, orchestrator).
- **No Ingress:** Direct port 5000 only (OAuth callback redirects require exact public domain paths). Arch: amd64 + aarch64.
- **Data:** `/data/postgres`, `/data/uploads`, `/data/jwt_secret`, `/data/options.json`.

### Vaultwarden (Rust / Alpine)
- **Upstream Base Image:** Extends `vaultwarden/server:1.37.5-alpine` (pinned tag). No source build.
- **Runtime Stack:** Adds `bash`, `python3`.
- **Entrypoint (`run.sh`):** Reads options via `bashio` → sets environment variables (`ROCKET_ADDRESS="0.0.0.0"`, `ROCKET_PORT=8000`, `DATA_FOLDER="/data"`, `WEB_VAULT_ENABLED=true`, etc.) → hands off to upstream `/start.sh` or `/vaultwarden`.
- **No Ingress:** Direct port 8000 only. Upstream Web Vault and Bitwarden clients require root paths (`/api`, `/identity`) and browser Secure Context (HTTPS or `http://localhost`) for WebCrypto (`window.crypto.subtle`). Arch: amd64 + aarch64 + armv7.
- **Data:** `/data/db.sqlite3` (SQLite) or external DB via `db_url`, `/data/rsa_key.pem`, `/data/attachments`, `/data/sends`. Hot backup enabled.

---

## Upstream Synchronization

See [`UPSTREAM.md`](UPSTREAM.md) for version matrix and sync tracking.

Check for upstream releases across all add-ons:
```bash
python scripts/check_upstream_updates.py
# or for markdown output:
python scripts/check_upstream_updates.py --markdown
```

### Securo Sync Checklist
1. Copy updated `backend/` and `frontend/` from upstream repository. Both `frontend/` and `backend/alembic/versions/` are 100% vanilla upstream code without custom modifications or renumbering.
2. **Preserve HAOS-specific backend files:**
   - `backend/pyproject.toml` (fastembed exclusion for Alpine musl)
3. **Re-apply active patches (see [`UPSTREAM.md`](UPSTREAM.md)):**
   - Check if upstream merged the PR in the new release.
   - If not yet merged upstream, re-apply active patches:
     `git apply --directory=securo patches/securo/*.patch`
   - If merged upstream, remove obsolete patch file from `patches/securo/` and update `UPSTREAM.md`.
4. Regenerate lockfile if backend dependencies changed: `cd securo/backend && uv lock`.
5. Update `UPSTREAM.md` with new upstream version and sync timestamp.

---

## Release Procedure (All Add-ons)

1. Bump `version` in `<addon>/config.yaml` using `<upstream_version>.<addon_revision>` (e.g., `version: "0.17.0.0"`).
2. **Add release notes in `<addon>/CHANGELOG.md`** under `## <upstream_version>.<addon_revision>`.
3. Update version in `UPSTREAM.md` and `<addon>/updater.json` if applicable.
4. Commit and push to `origin/main`. HAOS automatically detects the version bump and prompts users to update.

---

## Troubleshooting Guide

| Issue | Cause | Fix |
| :--- | :--- | :--- |
| `hash mismatch` during `pip install` | Outdated `uv.lock` | Run `cd <addon>/backend && uv lock` and commit both files. |
| Blank screen on deep links / OAuth callback | Nested relative asset resolution | Ensure `nginx.conf` contains the static alias route `location ~* ^/(?:.+/)?static/(.+)$`. |
| Cloudflare Error 524 on OAuth callback | Reverse proxy routing to wrong host port | Direct domains must route to Securo's host port (`8080`), not HA port `8123`. |
| `onnxruntime` build failure | No musl wheel on Alpine | Keep `fastembed` excluded from `pyproject.toml`. |
| `bashio` not found | Broken shebang or missing stub | Ensure shebang is `#!/usr/bin/with-contenv bashio`. |
| PostgreSQL migration error (vector/crypto) | Missing extension libraries | Verify `postgresql16-contrib` and `pgvector` compile in `Dockerfile`. |
| Login redirects to `http://` or loops (Shoutrrr) | `app_url` scheme mismatch, or proxy forwarding headers untrusted | Set `app_url` to the exact public URL; set `trusted_proxies: "*"` behind a proxy, then restart. |
| `database is locked` (Shoutrrr) | More than one queue worker on SQLite | Keep `queue_workers: 1`. |

---

## Git & Version Control
- **Never Commit or Push Without Asking:** NEVER run `git commit` or `git push` without explicit user permission/confirmation. Always ask and receive explicit approval first.

---

## Response Style & Efficiency
- Direct answers first. Technical reasoning follows when necessary.
- No conversational preamble, hollow closings, or restating the prompt.
- Structured output (code, tables, diffs).
- Clickable file links for all references.