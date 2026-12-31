# Changelog

## 0.2.1-ha

- Initial Home Assistant add-on release packaging [yianniscy84/rhyolite](https://github.com/yianniscy84/rhyolite) `v0.2.1` (`amd64`, `aarch64`, `armv7`).
- Direct host port `8090` (no Ingress).
- Supports multi-vault mode (`/share/rhyolite`) and single-vault override (`/share/obsidian`).
- Optional authentication (`auth_username`, `auth_password`, auto-persisted `auth_secret`, `auth_cookie_secure`) and `read_only` mode.
- Includes `translations/en.yaml` for user-friendly configuration labels in the HAOS UI.
