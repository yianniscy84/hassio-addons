# Changelog

## 0.25.350-ha1

- Add Home Assistant UI translations (`translations/en.yaml`).

## 0.25.350-ha

- Sync with upstream Jackett `v0.25.350` (from `v0.25.212`)

## 0.25.212-ha

- Sync with upstream Jackett `v0.25.212` (from `v0.25.176`)

## 0.25.176-ha

- Initial release of the Jackett Home Assistant OS app.
- Upstream version: Jackett `v0.25.176` (`Jackett.Binaries.LinuxMusl*` on Alpine 3.21).
- Exposes Web UI and Torznab API directly on port `9117` (`ingress: false`).
- Persists configuration, indexers, and logs under `/data/config` (`/data/xdg`), with `/media` and `/share` mapped read-write.
