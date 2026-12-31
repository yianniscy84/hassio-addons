# Upstream Tracker

This file tracks upstream versions for each addon.

Run `python scripts/check_upstream_updates.py` to query GitHub API and compare upstream releases against local configurations.

## Versioning Policy

All add-ons adhere to the format: `<upstream_version>-ha` (e.g. `1.37.5-ha`).
- If an add-on fix or packaging revision is applied to the same upstream version, append a sequential number: `<upstream_version>-ha<N>` (e.g. `1.37.5-ha1`, `1.37.5-ha2`).

## Version Matrix

### Securo (securo-finance/securo)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `securo/` | v0.29.0 | 0.29.0-ha1 | 2026-12-29 |

The Securo test add-on (`securo-test/`) was removed on 2026-10-04; `securo/` is now the only tracked Securo add-on and is validated directly via `docker build` + smoke test before release.

### OmniRoute (diegosouzapw/OmniRoute)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `omniroute/` | v3.8.56 | 3.8.56-ha | 2026-12-29 |

The OmniRoute test add-on (`omniroute-test/`) was removed on 2026-10-17; `omniroute/` is now the only tracked OmniRoute add-on and is validated directly via `docker build` + smoke test before release. Wraps the pinned `diegosouzapw/omniroute:<version>` image. Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### Memos (usememos/memos)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `memos/` | 26.11.3 | 26.11.3-ha | 2026-12-04 |

The memos add-on wraps the pre-built `neosmemo/memos` image. Bump `BUILD_FROM` in the Dockerfile (and `version` in `config.yaml`) to update.

### Blinko (blinkospace/blinko)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `blinko/` | 1.8.9 | 1.8.9-ha | 2026-11-05 |

The blinko add-on wraps the pre-built `blinkospace/blinko` image (amd64 + aarch64 only). Bump `BUILD_FROM` in the Dockerfile (and `version` in `config.yaml`) to update.

### FreeLLMAPI (tashfeenahmed/freellmapi)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `freellmapi/` | v0.16.91 | 0.16.91-ha1 | 2026-12-29 |

The freellmapi add-on wraps the pre-built `ghcr.io/tashfeenahmed/freellmapi` image (amd64 + aarch64). Bump `BUILD_FROM` in the Dockerfile (and `version` in `config.yaml`) to update.

### Shoutrrr (coollabsio/shoutrrr)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `shoutrrr/` | v1.6.0 | 1.6.0-ha1 | 2026-12-18 |

The shoutrrr add-on wraps the pre-built `ghcr.io/coollabsio/shoutrrr` image (amd64 + aarch64 only; upstream ships no armv7). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### Postiz (gitroomhq/postiz-app)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `postiz/` | v2.31.0 | 2.31.0-ha1 | 2026-12-29 |

The postiz add-on wraps the pre-built `ghcr.io/gitroomhq/postiz-app` image (amd64 + aarch64). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### Vaultwarden (dani-garcia/vaultwarden)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `vaultwarden/` | 1.38.0 | 1.38.0-ha1 | 2026-12-29 |

The vaultwarden add-on wraps the pre-built `vaultwarden/server:1.37.5-alpine` image (amd64, aarch64, armv7). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### Audiobookshelf (advplyr/audiobookshelf)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `audiobookshelf/` | v3.0.1 | 3.0.1-ha1 | 2026-12-29 |

The audiobookshelf add-on wraps the pre-built `ghcr.io/advplyr/audiobookshelf:3.0.1` image (amd64, aarch64). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### Trilium (TriliumNext/Trilium)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `trilium/` | v0.109.0 | 0.109.0-ha1 | 2026-12-29 |

The trilium add-on wraps the pre-built `triliumnext/trilium` image (amd64 + aarch64; upstream also publishes armv7 from its legacy Dockerfile). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### BookOrbit (bookorbit/bookorbit)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `bookorbit/` | v3.14.0 | 3.14.0-ha1 | 2026-12-29 |

The bookorbit app wraps the pre-built `ghcr.io/bookorbit/bookorbit` image (amd64 + aarch64; note that GHCR tags omit the leading `v`). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### Prowlarr (Prowlarr/Prowlarr)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `prowlarr/` | v3.2.1.5871 | 3.2.1.5871-ha1 | 2026-12-29 |

The prowlarr app packages the official `Prowlarr/Prowlarr` `linux-musl-core` release tarballs on Alpine 3.21 (`amd64` + `aarch64`). Bump `PROWLARR_VERSION` + `BUILD_VERSION` in `prowlarr/Dockerfile` (and `version` in `prowlarr/config.yaml`, plus `prowlarr/updater.json`) to update.

### Shelfmark (calibrain/shelfmark)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `shelfmark/` | v1.9.1 | 1.9.1-ha1 | 2026-12-29 |

The shelfmark app wraps the pre-built `ghcr.io/calibrain/shelfmark` image (`amd64` + `aarch64`). Bump `BUILD_FROM` + `BUILD_VERSION` in `shelfmark/Dockerfile` (and `version` in `shelfmark/config.yaml`, plus `shelfmark/updater.json`) to update.

### Jackett (Jackett/Jackett)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `jackett/` | v0.25.350 | 0.25.350-ha1 | 2026-12-29 |

The jackett app packages the official `Jackett/Jackett` `LinuxMusl` release tarballs on Alpine 3.21 (`amd64` + `aarch64`). Bump `JACKETT_VERSION` + `BUILD_VERSION` in `jackett/Dockerfile` (and `version` in `jackett/config.yaml`, plus `jackett/updater.json`) to update.

### FlareSolverr (FlareSolverr/FlareSolverr)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `flaresolverr/` | v3.5.2 | 3.5.2-ha2 | 2026-12-15 |

The flaresolverr app wraps the pre-built `ghcr.io/flaresolverr/flaresolverr` image (`amd64` + `aarch64`). Bump `BUILD_FROM` + `BUILD_VERSION` in `flaresolverr/Dockerfile` (and `version` in `flaresolverr/config.yaml`, plus `flaresolverr/updater.json`) to update.

### Obsidian (linuxserver/docker-obsidian)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `obsidian/` | v1.16.2-ls159 | 1.16.2-ls159-ha1 | 2026-12-29 |

The obsidian app wraps the pre-built `lscr.io/linuxserver/obsidian` image (`amd64` + `aarch64`, Debian Trixie + Selkies). Bump `BUILD_FROM` + `BUILD_VERSION` in `obsidian/Dockerfile` (and `version` in `obsidian/config.yaml`, plus `obsidian/updater.json`) to update.

### SilverBullet (silverbulletmd/silverbullet)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `silverbullet/` | 3.0.1 | 3.0.1-ha1 | 2026-12-30 |

The silverbullet app packages the official `silverbulletmd/silverbullet` server release binaries on Alpine 3.21 (`amd64`, `aarch64`, `armv7`). Bump `SILVERBULLET_VERSION` + `BUILD_VERSION` in `silverbullet/Dockerfile` (and `version` in `silverbullet/config.yaml`, plus `silverbullet/updater.json`) to update.

### Nodum (nodummd/nodum)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `nodum/` | v3.11.0 | 3.11.0-ha1 | 2026-12-30 |

The nodum app builds `nodummd/nodum` from source into a single all-in-one container (`amd64` + `aarch64`) bundling PostgreSQL + `pgvector`, dual Redis 7 instances, MinIO (`ghcr.io/coollabsio/minio`), FastAPI, Celery worker/beat, Next.js standalone, and Nginx. Bump `NODUM_VERSION` + `BUILD_VERSION` in `nodum/Dockerfile` (and `version` in `nodum/config.yaml`, plus `nodum/updater.json`) to update.

### Rhyolite (yianniscy84/rhyolite)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `rhyolite/` | v0.2.2 | 0.2.2-ha | 2026-12-31 |

The rhyolite app builds `yianniscy84/rhyolite` from source (`amd64`, `aarch64`, `armv7`) into a minimal `python:3.12-alpine` + FastAPI container serving the built React/Vite frontend on port `8090`. Bump `RHYOLITE_VERSION` + `BUILD_VERSION` in `rhyolite/Dockerfile` (and `version` in `rhyolite/config.yaml`, plus `rhyolite/updater.json`) to update.

### Portainer (portainer/portainer)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `portainer/` | 2.45.6 | 2.45.6-ha1 | 2026-12-18 |

The portainer app packages `portainer/portainer-ce` onto Alpine 3.21 (`amd64`, `aarch64`, `armv7`). Bump `BUILD_FROM` + `BUILD_VERSION` in `portainer/Dockerfile` (and `version` in `portainer/config.yaml`, plus `portainer/updater.json`) to update.

### Selkies (selkies-project/selkies)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `selkies/` | 2.3.2 | 2.3.2-ha1 | 2026-12-29 |

The selkies app wraps the pre-built `ghcr.io/selkies-project/selkies/desktop` image (`amd64` + `aarch64`, Ubuntu 26.04). Bump `BUILD_FROM` + `BUILD_VERSION` in `selkies/Dockerfile` (and `version` in `selkies/config.yaml`, plus `selkies/updater.json`) to update.

### Free Games Claimer (P-Adamiec/Free-Games-Claimer-Remaster)

| App | Upstream Version | App Version | Last Synced |
|-----|-----------------|-------------|-------------|
| `free-games-claimer/` | v1.18 | 1.18-ha3 | 2026-12-30 |

The free-games-claimer app wraps the pre-built `ghcr.io/p-adamiec/free-games-claimer-remaster` image (`amd64` + `aarch64`, Debian Trixie). Bump `BUILD_FROM` + `BUILD_VERSION` in `free-games-claimer/Dockerfile` (and `version` in `free-games-claimer/config.yaml`, plus `free-games-claimer/updater.json`) to update.

## Active Patches & Upstream PRs

### Securo

| Patch File | Upstream PR / Fork Branch | Target Files | Status |
|---|---|---|---|
| [`patches/securo/0002-enable-banking-connection-fingerprint-history.patch`](patches/securo/0002-enable-banking-connection-fingerprint-history.patch) | add-on only (no upstream PR) | `backend/app/core/config.py`<br>`backend/app/providers/enable_banking.py`<br>`backend/tests/test_providers_enable_banking.py` | Active |
| [`patches/securo/0003-enable-banking-session-expiry-diagnostics.patch`](patches/securo/0003-enable-banking-session-expiry-diagnostics.patch) | add-on only (no upstream PR) | `backend/app/providers/enable_banking.py`<br>`backend/tests/test_providers_enable_banking.py` | Active |

### Merged Upstream (PR #1106 in v0.16.5, PR #1224 in v0.22.0)

Upstream merged PR #1106 in v0.16.5 and PR #1224 in v0.22.0:
- `accounts.stable_external_id` (migration `097_account_stable_external_id.py`) populated from Enable Banking's `identification_hash`
- Duplicate-connection adoption on OAuth reconnect merged in upstream v0.22.0 via `_connection_holding_these_accounts` (PR #1224) matching on `stable_external_id`
- `run.sh` contains an automatic PostgreSQL rename for legacy `accounts.stable_id` to `accounts.stable_external_id` for installations upgraded from add-on 0.32/0.33.

Patch `0002` was rebased on v0.23.0 and retains what upstream does not cover:

| Fix | Rationale |
|---|---|
| `enable_banking_history_days` (default 999) + `strategy="longest"` | Add-on option; upstream deliberately ships 90 days. The two parts are coupled — dropping `strategy` while keeping 999 would make banks reject the window and fall back to 30 days. |
| `_txn_fingerprint` excludes the session-scoped `account_uid` | Fixes transaction-level duplication across re-keying/reauthorization sessions. |

When syncing Securo from upstream:
1. Check if the upstream release includes the PR/fix.
2. If included upstream, delete the patch file from `patches/securo/` and remove from this table.
3. If not yet included upstream, apply all active patches after copying upstream code:
   ```bash
   git apply --directory=securo patches/securo/*.patch
   git apply --directory=securo-test patches/securo/*.patch
   ```

## Upstream Repos

- https://github.com/securo-finance/securo
- https://github.com/diegosouzapw/OmniRoute
- https://github.com/usememos/memos
- https://github.com/blinkospace/blinko
- https://github.com/tashfeenahmed/freellmapi
- https://github.com/coollabsio/shoutrrr
- https://github.com/TriliumNext/Trilium
- https://github.com/bookorbit/bookorbit
- https://github.com/linuxserver/docker-obsidian
- https://github.com/silverbulletmd/silverbullet
- https://github.com/nodummd/nodum
- https://github.com/yianniscy84/rhyolite
- https://github.com/portainer/portainer
- https://github.com/P-Adamiec/Free-Games-Claimer-Remaster

## Sync Notes

### Securo

- Backend and frontend code are copied from upstream.
- Direct port access (port 8080); Ingress was dropped in add-on 0.35.0 so `frontend/` is 100% vanilla upstream code without patches.
- Alembic migrations (`alembic/versions/`) are 100% vanilla upstream code without any custom numbering or renumbering.
  - Legacy add-on migration shift (`098`..`103` in versions 0.34.1..0.17.0.0) and legacy `stable_id` column rename are automatically reconciled at startup in `run.sh` prior to running migrations.
- HAOS-modified backend files (do not overwrite on sync):
  - `securo/backend/pyproject.toml` — fastembed excluded (musl incompatibility)
- Active patches from `patches/securo/` must be reapplied if upstream has not yet merged them.
- `uv.lock` must be regenerated after syncing `pyproject.toml` (`uv lock`).
- `frontend/dist/` is NOT committed — built during `docker build`.

### OmniRoute

- Source is cloned from upstream during `docker build` (not committed to this repo)
- Both addons use the pre-built `diegosouzapw/omniroute:latest` image as base
- Redis is installed on top via `apt-get` (Debian-based image)
- HAOS-specific files are maintained in this repo:
  - `*/run.sh` — entry script (bashio, Redis, secrets generation)
  - `*/config.yaml` — addon manifest (ports, options, schema)
  - `*/Dockerfile` — extends official image with Redis + bashio stubs

### Memos

- Uses the pre-built `neosmemo/memos` image (pinned tag, not built from source)
- HAOS-specific files maintained in this repo:
  - `memos/run.sh` — entry script (bashio options, `MEMOS_*` exports, Postgres auto `CREATE DATABASE`, re-enters upstream entrypoint for privilege drop)
  - `memos/config.yaml` — addon manifest (port 5230, options, schema)
  - `memos/Dockerfile` — extends official image with bash/python3/psql + bashio stubs
- No ingress: upstream has no base-path support ([usememos/memos#3781](https://github.com/usememos/memos/issues/3781))
- External DB hosts use the internal add-on DNS pattern `{REPO}-{SLUG}` (see `memos/DOCS.md`)
- On update: bump `BUILD_FROM` + `BUILD_VERSION` in `memos/Dockerfile`, `version` in `memos/config.yaml`, and `updater.json`

### Blinko

- Uses the pre-built `blinkospace/blinko` image (pinned tag, not built from source)
- HAOS-specific files maintained in this repo:
  - `blinko/run.sh` — entry script (secret generation, bundled/external Postgres, prisma migrations with error handling, SIGTERM trap)
  - `blinko/config.yaml` — addon manifest (port 1111, options, schema)
  - `blinko/Dockerfile` — extends official image with bash + PostgreSQL server + bashio stubs, symlinks `/app/.blinko` → `/data/.blinko`
- No ingress: direct port 1111 only
- Bundled PostgreSQL in `/data/postgres` (default) mirrors the securo pattern; `db_url` option switches to an external server with auto `CREATE DATABASE`
- `run.sh` replicates upstream `start.sh` (migrate → seed → server) with error handling — **re-check upstream `start.sh` on every sync** for new steps
- On update: bump `BUILD_FROM` + `BUILD_VERSION` in `blinko/Dockerfile`, `version` in `blinko/config.yaml`, and `updater.json`

### Shoutrrr

- Uses the pre-built `ghcr.io/coollabsio/shoutrrr` image (pinned tag, not built from source; amd64 + aarch64)
- HAOS-specific files maintained in this repo:
  - `shoutrrr/run.sh` — entry script (bashio options → env, `/data` symlinks, APP_KEY lifecycle, handoff to the upstream serversideup entrypoint)
  - `shoutrrr/supervisor-start.sh` — runs after the entrypoint's init scripts to re-chown root-created files, then execs supervisord
  - `shoutrrr/Dockerfile` — extends the official image with jq/curl/tzdata + bashio stubs and patches every supervisord `[program:*]` with `user=www-data`
  - `shoutrrr/config.yaml` — addon manifest (port 8080, options, schema)
- Privileges: supervisord runs as root (needed to open `/dev/fd/1`) and every `[program:*]` carries `user=www-data`; PHP processes never run as root
- No ingress: Laravel/Inertia has no base-path support; direct port 8080 only
- Start-up automation is upstream's: `docker/entrypoint.d/10-init-app.sh` plus serversideup's `storage:link` → `migrate --force` → `optimize`. Do not duplicate it in `run.sh`; instead re-check `docker/entrypoint.d/`, `docker/supervisord.conf`, and `.env.example.prod` when syncing
- Persistence mirrors upstream compose volumes: `/var/www/html/storage` → `/data/storage`, `/var/www/html/database/sqlite` → `/data/sqlite`
- Add-on `app_url` is the source of truth for `APP_URL`, OAuth redirect URIs, `OCTANE_HTTPS` and `SESSION_SECURE_COOKIE`; keep it in sync with the URLs users actually open
- On update: bump `BUILD_FROM` + `BUILD_VERSION` in `shoutrrr/Dockerfile`, `version` in `shoutrrr/config.yaml`, and `updater.json`

### Trilium

- Uses the pre-built `triliumnext/trilium` image (pinned tag, not built from source; amd64 + aarch64)
- HAOS-specific files maintained in this repo:
  - `trilium/run.sh` — entry script (bashio options → `TRILIUM_*` env, `/data/trilium-data` ownership, handoff to the upstream `start-docker.sh`)
  - `trilium/config.yaml` — addon manifest (host port 8081 → container 8080, options, schema)
  - `trilium/Dockerfile` — extends the official image with bash/python3/tzdata + bashio stubs, sets `TRILIUM_DATA_DIR=/data/trilium-data`
- No ingress: direct port only (host 8081, container 8080). Do not add a base path — Trilium serves from `/`
- Data directory is owned by UID/GID `1000`; the upstream entrypoint only chowns `/home/node`, so `run.sh` prepares `/data/trilium-data` itself
- `run.sh` re-enters the upstream `start-docker.sh` instead of running `node ./main.mjs`, so the `USER_UID`/`USER_GID` remap and privilege drop stay upstream's responsibility — **re-check `apps/server/start-docker.sh` on every sync**
- The image `ENV TRILIUM_DATA_DIR` must stay in place: the upstream `docker_healthcheck.sh` reads `$TRILIUM_DATA_DIR/healthcheck-url`, and `run.sh` relies on the same location
- Config precedence is env > `config.ini` > defaults, so add-on options are exported as env vars (`TRILIUM_GENERAL_*`, `TRILIUM_NETWORK_*`, `TRILIUM_LOGGING_*`, `TRILIUM_SECURITY_*`). Re-check the env-var names in `apps/server/src/services/config.ts` when syncing
- On update: bump `BUILD_FROM` + `BUILD_VERSION` in `trilium/Dockerfile`, `version` in `trilium/config.yaml`, and `updater.json`

### BookOrbit

- Uses the pre-built `ghcr.io/bookorbit/bookorbit` image (pinned tag without leading `v`, amd64 + aarch64)
- Bundles PostgreSQL 18 + `postgresql18-contrib` + `postgresql-pgvector` on Alpine 3.24 in `/data/postgres` (or uses external `database_url`)
- `run.sh` sets `BOOKORBIT_FIX_PERMISSIONS=false` so upstream `entrypoint.sh` does not `chown -R` `/data/postgres`
- On update: bump `BUILD_FROM` + `BUILD_VERSION` in `bookorbit/Dockerfile`, `version` in `bookorbit/config.yaml`, and `updater.json`

### Free Games Claimer

- Uses the pre-built `ghcr.io/p-adamiec/free-games-claimer-remaster` image (pinned `v<version>` tag, amd64 + aarch64, Debian Trixie)
- Symlinks `/fgc/data` -> `/data/fgc` so Chromium profiles, `fgc.db`, screenshots, and optional `config.env` persist under `/data`
- Defaults `NOTIFY_UPDATES=false` so upstream does not prompt users to run `docker compose pull`
- Direct host ports: `7080` (noVNC) and `5900` (VNC), `ingress: false`
- On update: bump `BUILD_FROM` + `BUILD_VERSION` in `free-games-claimer/Dockerfile`, `version` in `free-games-claimer/config.yaml`, and `free-games-claimer/updater.json`
