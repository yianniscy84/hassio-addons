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
| `securo/` | v0.24.0 | 0.24.0-ha | 2026-12-04 |

The Securo test add-on (`securo-test/`) was removed on 2026-10-04; `securo/` is now the only tracked Securo add-on and is validated directly via `docker build` + smoke test before release.

### OmniRoute (diegosouzapw/OmniRoute)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `omniroute/` | v3.8.54 | 3.8.54-ha | 2026-11-21 |

The OmniRoute test add-on (`omniroute-test/`) was removed on 2026-10-17; `omniroute/` is now the only tracked OmniRoute add-on and is validated directly via `docker build` + smoke test before release. Clones from upstream Git tags. Bump `OMNIROUTE_VERSION` in the Dockerfile to update.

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
| `freellmapi/` | v0.16.62 | 0.16.62-ha | 2026-12-04 |

The freellmapi add-on wraps the pre-built `ghcr.io/tashfeenahmed/freellmapi` image (amd64 + aarch64). Bump `BUILD_FROM` in the Dockerfile (and `version` in `config.yaml`) to update.

### Shoutrrr (coollabsio/shoutrrr)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `shoutrrr/` | 1.5.9 | 1.5.9-ha | 2026-11-21 |

The shoutrrr add-on wraps the pre-built `ghcr.io/coollabsio/shoutrrr` image (amd64 + aarch64 only; upstream ships no armv7). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### Postiz (gitroomhq/postiz-app)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `postiz/` | v2.26.1 | 2.26.1-ha | 2026-12-04 |

The postiz add-on wraps the pre-built `ghcr.io/gitroomhq/postiz-app` image (amd64 + aarch64). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### Vaultwarden (dani-garcia/vaultwarden)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `vaultwarden/` | 1.37.5 | 1.37.5-ha | 2026-11-27 |

The vaultwarden add-on wraps the pre-built `vaultwarden/server:1.37.5-alpine` image (amd64, aarch64, armv7). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### Audiobookshelf (advplyr/audiobookshelf)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `audiobookshelf/` | v2.38.0 | 2.38.0-ha1 | 2026-11-27 |

The audiobookshelf add-on wraps the pre-built `ghcr.io/advplyr/audiobookshelf:2.38.0` image (amd64, aarch64). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### Trilium (TriliumNext/Trilium)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `trilium/` | v0.108.0 | 0.108.0-ha1 | 2026-11-29 |

The trilium add-on wraps the pre-built `triliumnext/trilium` image (amd64 + aarch64; upstream also publishes armv7 from its legacy Dockerfile). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

### Calibre-Web-Automated (crocodilestick/Calibre-Web-Automated)

| Addon | Upstream Version | Addon Version | Last Synced |
|-------|-----------------|---------------|-------------|
| `calibre-web-automated/` | v4.0.8 | 4.0.8-ha | 2026-12-05 |

The calibre-web-automated add-on wraps the pre-built `crocodilestick/calibre-web-automated` image (amd64 + aarch64). Bump `BUILD_FROM` + `BUILD_VERSION` in the Dockerfile (and `version` in `config.yaml`, plus `updater.json`) to update.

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
- https://github.com/crocodilestick/Calibre-Web-Automated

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

### Calibre-Web-Automated

- Uses the pre-built `crocodilestick/calibre-web-automated` image (pinned tag, not built from source; amd64 + aarch64)
- Upstream is based on `ghcr.io/linuxserver/baseimage-ubuntu:noble` with s6-overlay v3 (`/init`) managing `cwa-init`, `svc-calibre-web-automated`, `cwa-ingest-service`, `metadata-change-detector`, and related services
- HAOS-specific files maintained in this repo:
  - `calibre-web-automated/run.sh` — entry script (bashio options → env, `/data` symlinks for `/config`, `/calibre-library`, `/cwa-book-ingest`, handoff via `exec /init`)
  - `calibre-web-automated/config.yaml` — addon manifest (`init: false`, port 8083, `media`/`share` rw mounts, options, schema)
  - `calibre-web-automated/Dockerfile` — extends the official image with `bashio_stub.sh`, `with-contenv` fallback, and `/usr/bin/bashio` wrapper
- No ingress: direct port 8083 only (`http://[HOST]:[PORT:8083]/`)
- On update: bump `BUILD_FROM` + `BUILD_VERSION` in `calibre-web-automated/Dockerfile`, `version` in `calibre-web-automated/config.yaml`, and `updater.json`
