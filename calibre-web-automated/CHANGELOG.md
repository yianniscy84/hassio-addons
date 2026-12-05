# Changelog — Calibre-Web-Automated Add-on

## 4.0.8-ha

- Initial release of the Calibre-Web-Automated Home Assistant OS add-on.
- Upstream version: Calibre-Web-Automated `v4.0.8` (`crocodilestick/calibre-web-automated:v4.0.8`).
- Runs directly on port `8083` with zero ingress (`http://[HOST]:[PORT:8083]/`).
- Persists configuration in `/data/config` and defaults library and ingest folders to `/data/calibre-library` and `/data/cwa-book-ingest` (with `/media` and `/share` mounted read/write and configurable via `library_path` and `ingest_path`).
- Hands off to s6-overlay `/init` so all CWA background services (ingest watcher, metadata change detector, auto-library, and web server) run cleanly.
