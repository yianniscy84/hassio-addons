# Home Assistant Add-on: Prowlarr

Indexer manager and proxy built on the popular `*arr` `.NET` / React stack to integrate with your various PVR apps (Sonarr, Radarr, Lidarr, Readarr).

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

- **Centralized Indexer Management:** Configure torrent trackers and Usenet indexers once in Prowlarr.
- **Automatic App Sync:** Sync indexers, categories, and tags directly to Sonarr, Radarr, Lidarr, Readarr, and more.
- **Interactive Search & Grabbing:** Search across all indexers directly from the Prowlarr UI and send releases to your download clients.
- **Direct Port Access:** Runs directly on port `9696` with `/ping` watchdog healthcheck and optional `url_base` for reverse proxies.
- **Persistent `/data` Storage:** All databases, `config.xml`, and backups reside in `/data/config` for seamless Home Assistant backups.

## Installation

1. Add this repository to your Home Assistant Add-on Store:
   ```
   https://github.com/yianniscy84/hassio-addons
   ```
2. Find **Prowlarr** in the add-on store and click **Install**.
3. (Optional) Adjust configuration options under the **Configuration** tab.
4. Start the add-on and open the Web UI at `http://<your-ha-ip>:9696/`.

See [DOCS.md](DOCS.md) for detailed configuration and integration instructions.
