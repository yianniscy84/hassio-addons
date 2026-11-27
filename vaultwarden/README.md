# Home Assistant Add-on: Vaultwarden

[![Release](https://img.shields.io/badge/version-1.37.5.0-blue.svg?style=flat-square)](CHANGELOG.md)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20aarch64%20%7C%20armv7-brightgreen.svg?style=flat-square)](config.yaml)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](../LICENSE.md)

Lightweight Bitwarden-compatible password manager written in Rust, including Web Vault, WebSocket notifications, Bitwarden Send, and multi-client sync.

---

## Features

- **Full Bitwarden Client Compatibility:** Seamlessly connects with official Bitwarden apps for iOS, Android, macOS, Windows, Linux, CLI, and browser extensions (Chrome, Firefox, Safari, Edge, Brave).
- **Embedded Web Vault:** Full-featured modern Bitwarden Web Vault served directly on port `8000`.
- **Real-time WebSocket Sync:** Instant vault updates across all open clients without polling delays.
- **Bitwarden Send:** Securely transmit encrypted text snippets and files with configurable expiration.
- **Organizations & Sharing:** Create collections, share passwords with family or team members, and manage access policies.
- **Embedded SQLite or External DB:** Fast zero-configuration SQLite backend by default, with optional external PostgreSQL or MySQL support.
- **Low Resource Usage:** Built with Rust; typical idle memory usage is under 30 MB.
- **Hot Backups:** Native compatibility with Home Assistant OS snapshot and backup system.

---

## Port Mapping

| Port | Description |
| :--- | :--- |
| `8000/tcp` | Web Vault, Bitwarden sync API, and WebSocket notifications hub |

---

## Documentation

For setup instructions, reverse proxy configuration, and mobile app pairing, see [DOCS.md](DOCS.md).
