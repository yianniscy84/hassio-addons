# Obsidian Home Assistant Add-on

[![Version](https://img.shields.io/badge/version-1.15.1--ls157--ha-blue.svg)](CHANGELOG.md)
[![Upstream](https://img.shields.io/badge/upstream-linuxserver%2Fdocker--obsidian-purple.svg)](https://github.com/linuxserver/docker-obsidian)

Run the full **Obsidian** desktop application inside Home Assistant OS, streamed to your browser via **Selkies** over HTTPS (`https://[HOST]:3003/`), with plain Markdown (`.md`) vaults ready for backup and external sync.

## Features

- **Full Obsidian Desktop UI** in your browser via Selkies WebRTC/WebCodecs (`https://<host>:3003/`, plus `3002` HTTP for reverse proxies).
- **Plain `.md` Vaults on Disk:** Default `vault_dir` is `/share/obsidian` (accessible over Samba, SSH, Syncthing, Git, or Gemini) and `/config` is persisted to `/data/config` for automatic HAOS add-on backups.
- **MCP / Local REST API Ready:** Port `27124/tcp` is exposed for Obsidian's Local REST API / MCP plugins.
- **HAOS `/dev/shm` Safe:** Automatically passes `--disable-dev-shm-usage` so Electron runs smoothly without requiring `--shm-size=1gb`.

## Important: Update Default Credentials

Before using the add-on, open the **Configuration** tab and change the default `custom_user` (`obsidian`) and `password` (`changeme`).

See [DOCS.md](DOCS.md) for full setup, sync, and MCP/Gemini instructions.
