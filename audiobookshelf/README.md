# Home Assistant Add-on: Audiobookshelf

Self-hosted audiobook and podcast server with streaming, chapter navigation, multi-user support, progress syncing, and native mobile apps.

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

- **Audiobook & Podcast Management:** Stream your collection with progress tracking across all devices.
- **Chapter Support & Bookmarks:** Full chapter navigation and personal bookmarks.
- **Multi-User Support:** Dedicated user accounts, permissions, and listening statistics.
- **Mobile Apps & 3rd Party Clients:** Native apps for iOS & Android, plus Plappa and ShelfPlayer support.
- **Automated Backups:** Daily/weekly automated database and metadata backups into `/data/backups`.
- **Home Assistant & Music Assistant Integration:** Direct integration via API token for dashboard cards and multi-room audio playback.

## Installation

1. Add this repository to your Home Assistant Add-on Store:
   ```
   https://github.com/yianniscy84/hassio-addons
   ```
2. Find **Audiobookshelf** in the add-on store and click **Install**.
3. (Optional) Adjust configuration options under the **Configuration** tab.
4. Start the add-on and click **Open Web UI** (access on port `13378`).

## Documentation

See the full [Documentation](DOCS.md) for library setups, reverse proxy configurations, mobile apps, and Home Assistant integration.
