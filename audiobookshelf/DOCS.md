# Home Assistant Add-on: Audiobookshelf — Documentation

[Audiobookshelf](https://github.com/advplyr/audiobookshelf) is an open-source, self-hosted audiobook and podcast server.

---

## Table of Contents

1. [Initial Setup & First Login](#initial-setup--first-login)
2. [Media Storage & Libraries](#media-storage--libraries)
3. [Configuration Options](#configuration-options)
4. [Mobile Apps & Clients](#mobile-apps--clients)
5. [Home Assistant Integration](#home-assistant-integration)
6. [Music Assistant Integration](#music-assistant-integration)
7. [Reverse Proxy & Remote Access](#reverse-proxy--remote-access)
8. [Data Backup & Persistence](#data-backup--persistence)

---

## Initial Setup & First Login

1. Start the add-on from the Home Assistant Add-on Store.
2. Open the web interface at `http://<your-ha-ip>:13378/`.
3. On first load, Audiobookshelf will prompt you to create the initial **Root Administrator** account (username and password).
4. After logging in, you can create your first library (Audiobooks or Podcasts).

---

## Media Storage & Libraries

The add-on mounts Home Assistant's `/media` and `/share` folders in read/write mode.

When adding a library in the Audiobookshelf UI:
- **Audiobooks:** Select `/media/audiobooks` (or `/audiobooks`, or `/share/audiobooks`).
- **Podcasts:** Select `/media/podcasts` (or `/podcasts`, or `/share/podcasts`).

You can populate these folders using the **Samba Share** add-on, FTP, SSH, or direct disk mounting in Home Assistant OS.

---

## Configuration Options

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `router_base_path` | `str` | `""` | Base URL path. Leave empty for root (`/`) or set e.g. `/audiobookshelf` if using subpath reverse proxy. |
| `allow_iframe` | `bool` | `true` | Allows embedding the Audiobookshelf UI in an iframe inside Home Assistant dashboard cards. |
| `backup_path` | `str` | `"/data/backups"` | Destination folder for automated database and metadata backups. |
| `timezone` | `str` | `""` | Container timezone, e.g. `America/New_York` or `Europe/London`. |
| `log_level` | `list` | `info` | Log verbosity (`debug`, `info`, `warn`, `error`). |

---

## Mobile Apps & Clients

Audiobookshelf provides official and community apps:
- **Official iOS App:** Available on the Apple App Store / TestFlight.
- **Official Android App:** Available on Google Play and F-Droid.
- **Plappa (iOS/macOS):** Native Swift audiobook player connecting directly to Audiobookshelf.
- **ShelfPlayer (iOS/watchOS):** Native player for Apple Watch and iPhone.

When configuring the app:
- **Server Address:** `http://<your-ha-ip>:13378` (or your external HTTPS reverse proxy domain).
- **Username / Password:** Your Audiobookshelf credentials.

---

## Home Assistant Integration

You can integrate Audiobookshelf into Home Assistant dashboards and automations via the custom Audiobookshelf integration (available via HACS):
1. In Audiobookshelf, go to **Settings** > **Users** > edit your user and generate an **API token**.
2. In Home Assistant (with HACS), install the **Audiobookshelf** integration.
3. Configure the host (`http://127.0.0.1:13378` or `http://homeassistant.local:13378`) and paste your API token.
4. Enjoy real-time listening sensors, active session counts, and library statistics!

---

## Music Assistant Integration

[Music Assistant](https://music-assistant.io/) natively supports Audiobookshelf as a media provider:
1. Open Music Assistant > **Settings** > **Music Providers** > **Add Provider**.
2. Select **Audiobookshelf**.
3. Enter your server URL (`http://<ha-ip>:13378`) and API key.
4. Play and sync your audiobooks across Sonos, Google Cast, AirPlay, and Home Assistant media players.

---

## Reverse Proxy & Remote Access

If you access your Home Assistant externally using Nginx Proxy Manager, Caddy, or Cloudflare Tunnels:
- Forward incoming requests (e.g. `https://audiobooks.yourdomain.com`) to host port `13378`.
- Ensure WebSocket forwarding is enabled:
  ```nginx
  proxy_set_header Upgrade $http_upgrade;
  proxy_set_header Connection "upgrade";
  proxy_set_header Host $host;
  ```

---

## Data Backup & Persistence

- **Database & Settings:** Stored in `/data/config/absdatabase.sqlite` (included in Home Assistant OS snapshots).
- **Artwork & Metadata Cache:** Stored in `/data/metadata`.
- **Scheduled Backups:** Automatically stored in `/data/backups`.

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
