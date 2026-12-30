# Changelog

## 1.9.1-ha1

- Add Home Assistant UI translations (`translations/en.yaml`).

## 1.9.1-ha

- Sync with upstream Shelfmark v1.9.1 (`ghcr.io/calibrain/shelfmark:v1.9.1`)

## 1.8.0-ha

- Initial release of the Shelfmark Home Assistant OS app.
- Upstream version: Shelfmark `v1.8.0` (`ghcr.io/calibrain/shelfmark:v1.8.0`).
- Exposes Web UI and API directly on port `8084` (`ingress: false`).
- Persists configuration (`/data/config`), logs (`/data/logs`), and default downloads (`/data/books`) under `/data`, with `/media` and `/share` mapped read-write.
