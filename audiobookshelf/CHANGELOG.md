# Changelog — Audiobookshelf Add-on

## 2.38.0.0

- Initial release of the Audiobookshelf Home Assistant OS add-on.
- Upstream version: Audiobookshelf `v2.38.0` (`ghcr.io/advplyr/audiobookshelf:2.38.0`).
- Runs directly on port `13378` for full WebSocket and native mobile app compatibility.
- Persistent SQLite database, JWT tokens, and configuration in `/data/config`.
- Persistent metadata and artwork transcode cache in `/data/metadata`.
- Automated daily/weekly backups stored in `/data/backups`.
- Read/write access to Home Assistant `/media` and `/share` folders with automatic convenience symlinks.
- Configurable base path (`router_base_path`), iframe embedding (`allow_iframe`), and timezone (`timezone`).
