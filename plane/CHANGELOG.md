# Changelog — Plane Add-on

## 1.5.1-ha2

- Pre-populate `domain_name` with `homeassistant.local:8090` by default.
- Automatically append host port to `DOMAIN_NAME` in `run.sh` if omitted, preventing Plane redirects from bouncing to the Home Assistant dashboard on port 80.
- Export `WEB_URL` explicitly for internal SPA and API linking.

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
