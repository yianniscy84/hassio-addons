# Changelog

## 1.18-ha

- Initial Home Assistant OS add-on release packaging [P-Adamiec/Free-Games-Claimer-Remaster](https://github.com/P-Adamiec/Free-Games-Claimer-Remaster) `v1.18`.
- Wraps the official pre-built multi-arch image (`ghcr.io/p-adamiec/free-games-claimer-remaster:v1.18`) for `amd64` and `aarch64`.
- Direct host port mapping (`7080` for noVNC, `5900` for VNC) with `ingress: false`.
- Persists browser profiles, database, screenshots, and optional `config.env` in `/data/fgc` (symlinked from `/fgc/data`).
- Defaults to `stores: "steam,epic,prime,gog"`, `scheduler_hours: 12`, `run_on_startup: true`, `run_once: false`, and `NOTIFY_UPDATES=false`.
