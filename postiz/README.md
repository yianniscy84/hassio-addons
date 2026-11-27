# Home Assistant OS Add-on: Postiz

[![Release](https://img.shields.io/badge/version-2.26.0--ha-blue.svg?style=flat-square)](CHANGELOG.md)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20aarch64-brightgreen.svg?style=flat-square)](#)
[![Stage](https://img.shields.io/badge/stage-stable-green.svg?style=flat-square)](#)

[Postiz](https://github.com/gitroomhq/postiz-app) is an open-source social media scheduling, analytics, and automation platform with AI agent workflows and Model Context Protocol (MCP) integrations.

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

- **Social Media Scheduling** — Manage and schedule posts across X (Twitter), LinkedIn, YouTube, Instagram, Facebook, TikTok, Threads, Pinterest, Reddit, Bluesky, Mastodon, and Discord.
- **Embedded Zero-Config Architecture** — Includes bundled PostgreSQL and Redis instances for 1-click startup without external dependencies.
- **Persistent Data** — Storage, database, and encryption keys reside under `/data` and are included in Home Assistant snapshots (`backup: hot`).
- **Flexible Deployment** — Support for external PostgreSQL (`db_url`), external Redis (`redis_url`), and Cloudflare R2 object storage.
- **MCP Integration** — Connect Claude, Cursor, and Home Assistant agents to automate social media campaigns.

For complete setup instructions and configuration options, see [DOCS.md](DOCS.md).

