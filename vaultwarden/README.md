# Home Assistant Add-on: Vaultwarden

[![Release](https://img.shields.io/badge/version-1.37.5--ha-blue.svg?style=flat-square)](CHANGELOG.md)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20aarch64%20%7C%20armv7-brightgreen.svg?style=flat-square)](config.yaml)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](../LICENSE.md)

Lightweight Bitwarden-compatible password manager written in Rust, including Web Vault, WebSocket notifications, Bitwarden Send, and multi-client sync.

---

## ☕ Support the Project

I build and maintain these Home Assistant add-ons in my spare time. Between keeping up with upstream releases, Home Assistant core updates, and testing across different hardware, a lot of evenings and weekends go into keeping everything running smoothly.

I don't use every single add-on in my own daily home setup, but I still set up test environments and occasionally pay for test services or subscriptions just to troubleshoot issues, reproduce bugs, and make sure things work reliably for everyone who does.

If any of these add-ons save you time, solve a headache, or make your setup a little easier, buying me a coffee or chipping in is a great way to say thanks and helps cover testing costs!

| Method | Link |
| :--- | :--- |
| ⭐ **Star the Repository** | [![Star](https://img.shields.io/github/stars/yianniscy84/hassio-addons?style=social)](https://github.com/yianniscy84/hassio-addons/stargazers) |
| ☕ **Buy Me a Coffee** | [![Buy Me A Coffee](https://img.shields.io/badge/Donate-Buy%20Me%20a%20Coffee-FFDD00?style=flat-square&logo=buy-me-a-coffee&logoColor=white)](https://www.buymeacoffee.com/yianniscy84) |
| 🍵 **Ko-fi** | [![Ko-fi](https://img.shields.io/badge/Donate-Ko--fi-FF5E5B?style=flat-square&logo=kofi&logoColor=white)](https://ko-fi.com/yianniscy84) |
| 🅿️ **PayPal** | [![PayPal](https://img.shields.io/badge/Donate-PayPal-00457C?style=flat-square&logo=paypal&logoColor=white)](https://www.paypal.me/ioannisioannou) |

---

## Features

- **Full Bitwarden Client Compatibility:** Seamlessly connects with official Bitwarden apps for iOS, Android, macOS, Windows, Linux, CLI, and browser extensions (Chrome, Firefox, Safari, Edge, Brave).
- **Embedded Web Vault:** Full-featured modern Bitwarden Web Vault served directly on port `8000`.
- **Real-time WebSocket Sync:** Instant vault updates across all open clients without polling delays.
- **Bitwarden Send:** Securely transmit encrypted text snippets and files with configurable expiration.
- **Organizations & Sharing:** Create collections, share passwords with family or team members, and manage access policies.
- **Embedded SQLite or External DB:** Fast zero-configuration SQLite backend by default, with optional external PostgreSQL or MySQL support.
- **Low Resource Usage:** Built with Rust; typical idle memory usage is under 30 MB.
- **Hot Backups:** Native compatibility with Home Assistant OS snapshot and backup system.

---

## Port Mapping

| Port | Description |
| :--- | :--- |
| `8000/tcp` | Web Vault, Bitwarden sync API, and WebSocket notifications hub |

---

## Documentation

For setup instructions, reverse proxy configuration, and mobile app pairing, see [DOCS.md](DOCS.md).
