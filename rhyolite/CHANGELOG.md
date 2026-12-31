# Changelog

## 0.2.2-ha

- Bump upstream [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) to `v0.2.2`.
- Security hardening (`e72b167`): path safety, auth hardening, upload validation, response headers, and `DOMPurify` sanitization for Mermaid SVG rendering.
- `AGPL-3.0` license doc fixes (`b110c67`) and refreshed README (`f02d758`).

## 0.2.1-ha

- Initial Home Assistant add-on release packaging [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) `v0.2.1` (`amd64`, `aarch64`, `armv7`).
- Direct host port `8090` (no Ingress).
- Supports multi-vault mode (`/share/rhyolite`) and single-vault override (`/share/obsidian`).
- Optional authentication (`auth_username`, `auth_password`, auto-persisted `auth_secret`, `auth_cookie_secure`) and `read_only` mode.
- Includes `translations/en.yaml` for user-friendly configuration labels in the HAOS UI.
