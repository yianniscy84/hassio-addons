# Changelog

## 3.0.1-ha1

- Add `translations/en.yaml` for user-friendly option labels and descriptions in the Home Assistant OS UI.

## 3.0.1-ha

- Initial Home Assistant add-on release packaging SilverBullet `3.0.1` (`amd64`, `aarch64`, `armv7`).
- Direct host port `3005` mapped to container port `3000` (no Ingress).
- Configurable `folder` (defaults to `/data/space`; supports `/share/...` such as an existing Obsidian vault).
- Optional authentication (`user` / `password`), `read_only`, `index_page`, `url_prefix`, and `timezone` options.
