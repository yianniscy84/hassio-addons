# Changelog — Trilium Add-on

## 0.109.0-ha1

- Breaking change: renamed `TRILIUM_SECURITY_BACKEND_SCRIPTING_ENABLED` to `backend_scripting_enabled` and `TRILIUM_SECURITY_SQL_CONSOLE_ENABLED` to `sql_console_enabled`; added `translations/en.yaml`.

## 0.109.0-ha

- Sync with upstream TriliumNext v0.109.0 (`triliumnext/trilium:v0.109.0`)
- Note: Add-on is unaffected by the upstream Docker volume path warning because `TRILIUM_DATA_DIR=/data/trilium-data` is set explicitly

## 0.108.1-ha

- Sync with upstream TriliumNext v0.108.1 (`triliumnext/trilium:v0.108.1`)
- Upstream: Mobile sync & protected notes fixes, Docker upgrade empty-document fix, freeze fixes, and two security fixes in shared notes and safe import

## 0.108.0-ha1

- Add support for Trilium security configuration options:
  - `TRILIUM_SECURITY_BACKEND_SCRIPTING_ENABLED`: Enable backend server-side script execution (default: `false`).
  - `TRILIUM_SECURITY_SQL_CONSOLE_ENABLED`: Enable SQL console execution and direct queries (default: `false`).

## 0.108.0-ha

- Initial release of the Trilium Home Assistant OS add-on.
- Upstream version: TriliumNext Trilium `v0.108.0` (`triliumnext/trilium:v0.108.0`).
- Runs directly on port `8081` (container port `8080`) for full web UI, ETAPI, and client sync compatibility.
- Persistent data directory at `/data/trilium-data` (SQLite `document.db`, `config.ini`, `backup/`, `log/`), captured by Home Assistant backups.
- Upstream daily database backups retained in `/data/trilium-data/backup`.
- Configurable instance name, timezone, log retention, read-only mode, and trusted reverse proxy support.
- `watchdog` health check based on the Trilium web interface.
