# Changelog — Prowlarr Add-on

## 3.2.1.5871-ha1

- Add Home Assistant UI translations (`translations/en.yaml`).

## 3.2.1.5871-ha

- Sync with upstream Prowlarr `v3.2.1.5871` (`linux-musl-core` on Alpine 3.21)

## 3.1.0.5799-ha

- Initial release of the Prowlarr Home Assistant OS add-on.
- Upstream version: Prowlarr `v3.1.0.5799` (`linux-musl-core` on Alpine 3.21).
- Runs directly on port `9696` (`ingress: false`) with `/ping` watchdog healthcheck.
- Persistent configuration, SQLite databases, and logs stored in `/data/config` (and `XDG_CONFIG_HOME=/data/xdg`).
- Read/write access to Home Assistant `/media` and `/share` folders.
- Configurable `url_base`, `log_level`, and `timezone` options.
