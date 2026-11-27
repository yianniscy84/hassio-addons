# Securo Add-on — Architecture, Quirks & Synchronization Guide

This document captures deep technical requirements, architectural constraints, and sync procedures for the **Securo** Home Assistant OS add-on (`securo/`).

---

## 1. Stack & Architecture

- **Runtime:** Python 3.12 on Alpine Linux.
- **Frontend:** React SPA served via Nginx (vanilla upstream build, port 80 inside container, exposed on host port 8080).
- **Backend:** FastAPI (Python 3.12) running under Uvicorn behind Nginx reverse proxy.
- **Database:** Bundled PostgreSQL 16 located at `/data/postgres`.
  - Required extensions: `pgcrypto` (from `postgresql16-contrib`) and `pgvector` (compiled from source in `Dockerfile`).
  - Migrations: Managed via Alembic (`alembic upgrade head`) executed on container start in `run.sh`.
- **Cache & Task Queue:**
  - Redis: Ephemeral in-memory broker and cache (`/var/run/redis.sock` or `localhost:6379`).
  - Celery: Background worker and Celery Beat daemon supervised inside container.
- **MCP Server:** Port 8765 (JSON-RPC with JWT authentication) for AI agent integration.

---

## 2. Invariants & Footguns

### Dependency Management & Lockfile
- **No `requirements.txt`:** Dependencies are declared in `backend/pyproject.toml`.
- **Lockfile:** `backend/uv.lock` is generated using:
  ```bash
  cd securo/backend && uv export --frozen --no-emit-project > requirements.txt # or uv lock
  ```
- **Alpine / Musl Wheel Constraints:**
  - Packages requiring compiled C extensions must have `musllinux` wheels or compile cleanly with Alpine build dependencies (`gcc`, `musl-dev`, `python3-dev`, `libffi-dev`, `openssl-dev`).
  - **`onnxruntime` (`fastembed`) lacks musl wheels:** It causes hard build failures on Alpine. Therefore, `fastembed` must remain excluded from `backend/pyproject.toml`. Default embeddings use `ollama` or OpenAI-compatible endpoints.

### Nginx Routing & Deep Links
- **Static Alias Route:** OAuth callbacks and deep links resolve nested relative paths. `nginx.conf` must maintain:
  ```nginx
  location ~* ^/(?:.+/)?static/(.+)$ {
      alias /app/frontend/dist/static/$1;
  }
  ```
- **Direct Domain Routing (No Ingress):**
  - Securo runs on direct host port `8080` (not Ingress).
  - External reverse proxies (Nginx Proxy Manager, Cloudflare) must forward directly to host port `8080`, not Home Assistant port `8123`.

### Data Persistence
- All state resides under `/data`:
  - `/data/postgres`: Database cluster (captured by HAOS backups).
  - `/data/redis`: Redis persistent dumps (if enabled).
  - `/data/options.json`: Home Assistant add-on options parsed via `bashio`.

---

## 3. Upstream Synchronization Checklist

When updating Securo to a new upstream release:

1. **Upstream Source Sync:**
   - Copy updated `backend/` and `frontend/` from `securo-finance/securo`.
   - Ensure `frontend/` and `backend/alembic/versions/` are 100% vanilla upstream code without custom modifications or renumbering.
2. **Preserve HAOS-Specific Modifications:**
   - Verify `backend/pyproject.toml` keeps `fastembed` excluded.
3. **Re-apply Active Patches:**
   - Check [UPSTREAM.md](../UPSTREAM.md) for active patches in `patches/securo/`:
     ```bash
     git apply --directory=securo patches/securo/*.patch
     ```
   - If an active patch has been merged upstream in the new release, delete the patch file from `patches/securo/` and update `UPSTREAM.md`.
4. **Regenerate Lockfile:**
   - If backend dependencies changed:
     ```bash
     cd securo/backend && uv lock
     ```
5. **Update Versioning:**
   - Bump `version` in `securo/config.yaml` using `<upstream_version>.<addon_revision>` (e.g. `0.23.0.0`).
   - Update `securo/updater.json` and [UPSTREAM.md](../UPSTREAM.md).
   - Document changes in `securo/CHANGELOG.md`.

---

## 4. Troubleshooting Reference

| Symptom | Root Cause | Solution |
| :--- | :--- | :--- |
| `hash mismatch` during `pip install` | Outdated `uv.lock` | Run `cd securo/backend && uv lock` and commit updated lockfile. |
| Blank screen on deep links or OAuth callbacks | Nested relative asset resolution | Ensure `nginx.conf` contains the static alias route `location ~* ^/(?:.+/)?static/(.+)$`. |
| Cloudflare Error 524 on OAuth redirect | Reverse proxy forwarding to HA port | Direct domains must route to Securo's host port (`8080`), not HA port `8123`. |
| `onnxruntime` build failure | No musl wheel on Alpine | Keep `fastembed` excluded from `backend/pyproject.toml`. |
| PostgreSQL migration error (vector/crypto) | Missing extension libraries | Verify `postgresql16-contrib` and `pgvector` compile in `Dockerfile`. |
| Legacy schema error on upgrade | Old column `accounts.stable_id` | `run.sh` contains an automatic rename to `accounts.stable_external_id` for installations upgraded from 0.32/0.33. |
