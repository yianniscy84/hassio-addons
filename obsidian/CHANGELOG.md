# Changelog

## 1.16.2-ls159-ha1

- Add Home Assistant UI translations (`translations/en.yaml`).

## 1.16.2-ls159-ha

- Sync with upstream linuxserver/obsidian `v1.16.2-ls159` (`lscr.io/linuxserver/obsidian:v1.16.2-ls159`)

## 1.15.1-ls157-ha

- Initial Home Assistant OS add-on release wrapping `lscr.io/linuxserver/obsidian:v1.15.1-ls157`
- Direct host port mappings (`3003` HTTPS Selkies UI, `3002` HTTP reverse-proxy UI, `27124` optional Local REST API / MCP port) with `ingress: false`
- Persistent `/data/config` symlinked to `/config` for HAOS backups and configurable `vault_dir` (default `/share/obsidian`) with `share` mapped read/write for easy `.md` file backup & external sync
- Default login credentials (`obsidian` / `changeme`) configurable via add-on options
- Automatic `--disable-dev-shm-usage` mitigation for HAOS's 64MB `/dev/shm` default
