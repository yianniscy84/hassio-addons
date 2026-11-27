# Changelog — Plane Add-on

## 1.5.1-ha3

- Switched default host port from `8090` to `8045` (`80/tcp: 8045`).
- Removed duplicate `port` option from configuration and schema; `run.sh` now auto-detects the host port directly from the Supervisor Network mapping via `bashio::addon.port`.
- Auto-redirect `/god-mode` to `/god-mode/` via Caddy reverse proxy to prevent React Router basename mismatch.
- Export clean bare `DOMAIN_NAME` and explicit `WEB_URL` with port for internal linking.

## 1.5.1-ha2

- Set default `domain_name` to `homeassistant.local` (bare FQDN) and auto-sanitize input so Plane's hostname regex validation passes.
- Auto-pair domain with configured port into `WEB_URL`, ensuring all internal links and redirects stay on port 8090 without bouncing to Home Assistant on port 80.
- Patch Caddy reverse proxy to auto-redirect `/god-mode` to `/god-mode/`, preventing React Router basename mismatch blank screens.

## 1.5.1-ha1

- Fixed container port mapping in `config.yaml` (`80/tcp: 8090`) so host requests map to container port 80 where Plane's Caddy proxy listens.
- Fixed `webui` and `watchdog` references to `[PORT:80]`.

## 1.5.1-ha

- Initial release of the Plane Home Assistant OS add-on.
- Upstream version: Plane Community `v1.5.1` (`makeplane/plane-aio-community:v1.5.1`).
- Runs directly on port `8090` (mapped `8090/tcp: 80`) with zero Ingress.
- Self-contained out-of-the-box architecture bundling PostgreSQL 16, Redis, and MinIO storage in `/data`.
- Support for external PostgreSQL, Redis, and S3 storage via `config.yaml` options.
- Automated cryptographic secret persistence in `/data/plane_secret_key` and `/data/plane_live_key`.
