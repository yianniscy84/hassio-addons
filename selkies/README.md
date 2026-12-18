# Selkies Home Assistant Add-on

[![Version](https://img.shields.io/badge/version-2.3.0--ha-blue.svg)](CHANGELOG.md)
[![Upstream](https://img.shields.io/badge/upstream-selkies--project%2Fselkies-purple.svg)](https://github.com/selkies-project/selkies)

Run a full **Selkies** Linux desktop inside Home Assistant OS, streamed to your browser over HTTPS (`https://[HOST]:8085/`) with persistent `/data/home` storage and built-in `proot-apps` support.

## Features

- **Low-Latency HTML5 Desktop:** Streamed via WebSockets (with opt-in WebRTC), two-way clipboard, audio, and gamepad support.
- **Persistent Home & `/share` Access:** `/home/ubuntu` is persisted to `/data/home` for automatic HAOS add-on backups, with `/share` linked at `/home/ubuntu/share`.
- **Built-in App Runner:** Includes Selkies' `proot-apps` dashboard panel and `APPIMAGE_EXTRACT_AND_RUN=1` for installing persistent desktop apps.
- **HAOS `/dev/shm` Safe:** Automatically applies `--disable-dev-shm-usage` mitigation for Chromium-based browsers under HAOS's 64MB `/dev/shm` limit.

## Important: Update Default Credentials

Before using the add-on, open the **Configuration** tab and change the default `password` (`changeme`).

See [DOCS.md](DOCS.md) for full setup, reverse proxy, and app persistence details.
