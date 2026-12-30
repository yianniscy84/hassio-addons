# Changelog

## 2.3.2-ha1

- Add Home Assistant UI translations (`translations/en.yaml`).

## 2.3.2-ha

- Sync with upstream Selkies `2.3.2` (`ghcr.io/selkies-project/selkies/desktop:2.3.2-ubuntu26.04`)
- Security: Fixes memory exhaustion DoS flaws in unauthenticated and view-only sessions

## 2.3.0-ha

- Initial Home Assistant OS add-on release wrapping `ghcr.io/selkies-project/selkies/desktop:2.3.0-ubuntu26.04` (`amd64` + `aarch64`)
- Direct host port mapping (`8085/tcp` -> `8080/tcp`) with `ingress: false` and HTTPS enabled by default
- Persistent `/data/home` symlinked to `/home/ubuntu` for HAOS backups, plus `/share` linked at `/home/ubuntu/share`
- Configurable authentication (`basic_auth_user` / `password`), transport mode (`websockets` / `webrtc`), Wayland toggle, and timezone
- Automatic `--disable-dev-shm-usage` mitigation for HAOS's 64MB `/dev/shm` default
