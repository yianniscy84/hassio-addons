# Changelog

All notable changes to the Vaultwarden Home Assistant add-on will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## 1.37.5-ha

### Added
- Initial release of the Vaultwarden Home Assistant OS add-on.
- Packaging upstream release `1.37.5` based on `vaultwarden/server:1.37.5-alpine`.
- Native multi-architecture support for `amd64`, `aarch64`, and `armv7`.
- Embedded Web Vault and Bitwarden API exposed on direct port `8000`.
- Integrated real-time WebSocket notifications hub on the primary port.
- Built-in SQLite database under `/data/db.sqlite3` with HA hot backup support.
- Optional external database support (PostgreSQL and MySQL via `db_url`).
- Built-in SMTP email support with configurable security modes.
- Configurable domain URL, signups policy, email domain whitelist, and admin token for `/admin`.
- Healthcheck watchdog integration via `/alive`.
