# Changelog — Audiobookshelf Add-on

## 2.39.0-ha

- Sync with upstream Audiobookshelf v2.39.0 (`ghcr.io/advplyr/audiobookshelf:2.39.0`)
- Upstream: Podcast episode batch API endpoints, crash/upload/cache fixes, and access-control hardening

## 2.38.0-ha1

- **Fix:** Fixed infinite spinning loading screen on web interface (`http://[HOST]:13378/`).
- Only export `ROUTER_BASE_PATH` when explicitly set in add-on configuration, allowing upstream Audiobookshelf to retain its default `/audiobookshelf` route matching the precompiled Nuxt client assets.

## 2.38.0-ha

- Initial release of the Audiobookshelf Home Assistant OS add-on.
- Upstream version: Audiobookshelf `v2.38.0` (`ghcr.io/advplyr/audiobookshelf:2.38.0`).
- Runs directly on port `13378` for full WebSocket and native mobile app compatibility.
- Persistent SQLite database, JWT tokens, and configuration in `/data/config`.
- Persistent metadata and artwork transcode cache in `/data/metadata`.
- Automated daily/weekly backups stored in `/data/backups`.
- Read/write access to Home Assistant `/media` and `/share` folders with automatic convenience symlinks.
- Configurable base path (`router_base_path`), iframe embedding (`allow_iframe`), and timezone (`timezone`).
