# Home Assistant Add-on: Prowlarr — Documentation

[Prowlarr](https://github.com/Prowlarr/Prowlarr) is an indexer manager and proxy built on the popular `*arr` `.NET` / React stack to integrate with your various PVR apps (Sonarr, Radarr, Lidarr, Readarr, Mylar3, Whisparr) and download clients.

---

## Table of Contents

1. [Initial Setup & First Login](#initial-setup--first-login)
2. [Configuration Options](#configuration-options)
3. [Connecting \*arr Apps](#connecting-arr-apps)
4. [Reverse Proxy & Remote Access](#reverse-proxy--remote-access)
5. [Data Backup & Persistence](#data-backup--persistence)

---

## Initial Setup & First Login

1. Start the add-on from the Home Assistant Add-on Store.
2. Open the web interface at `http://<your-ha-ip>:9696/`.
3. On first visit, Prowlarr will prompt you to configure **Authentication** (Forms or Basic) and create your administrator username and password.
4. Once logged in, add your indexers under **Indexers → Add Indexer**.

---

## Configuration Options

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `url_base` | `str` | `""` | Base URL path for reverse proxy subpaths (e.g. `/prowlarr`). Leave empty for root (`/`). |
| `log_level` | `list` | `info` | Log verbosity (`trace`, `debug`, `info`, `warn`, `error`, `fatal`). |
| `timezone` | `str` | `""` | Container timezone, e.g. `America/New_York` or `Europe/London`. |

---

## Connecting \*arr Apps

Prowlarr syncs indexers and categories automatically to your PVR apps:

1. In Prowlarr, go to **Settings → Apps → + (Add Application)**.
2. Select your app (e.g., **Sonarr**, **Radarr**, **Lidarr**, **Readarr**).
3. Set **Prowlarr Server** to `http://<your-ha-ip>:9696` (or the internal Docker/HA host address).
4. Set the target app's **Server** URL and **API Key** (found in the target app under **Settings → General**).
5. Click **Test** and **Save**.

---

## Reverse Proxy & Remote Access

If you expose Prowlarr behind a reverse proxy (Nginx Proxy Manager, Caddy, Traefik) under a subpath:
1. Set `url_base` in the add-on **Configuration** tab (e.g., `/prowlarr`) and restart the add-on.
2. Forward proxy traffic to `http://<your-ha-ip>:9696/prowlarr`.

---

## Data Backup & Persistence

All Prowlarr configuration, SQLite databases (`prowlarr.db`, `logs.db`), backups, and logs are stored in `/data/config` (with XDG runtime data in `/data/xdg`), which is automatically persisted across add-on restarts, updates, and Home Assistant OS backups.
