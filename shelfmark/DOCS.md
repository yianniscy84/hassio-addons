# Home Assistant App: Shelfmark — Documentation

[Shelfmark](https://github.com/calibrain/shelfmark) is a self-hosted ebook and audiobook search and download manager with a web UI, universal metadata search, direct downloads with built-in Cloudflare bypass, and Prowlarr/Jackett/download client integrations.

---

## Access & Initial Setup

Shelfmark runs on direct host port `8084`:

```text
http://<your-ha-ip>:8084/
```

On first launch, Shelfmark presents an onboarding wizard to configure your authentication, search mode, and download destination.

---

## Configuration Options

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `ingest_dir` | `str` | `"/data/books"` | Destination directory where downloaded books and audiobooks are saved (`/books` is symlinked here). You can also point this to `/media/...` or `/share/...`. |
| `search_mode` | `list` | `"universal"` | Search mode (`universal` for metadata providers + indexers/direct sources, or `direct` for direct download sources only). |
| `timezone` | `str` | `""` | Container timezone, e.g. `America/New_York` or `Europe/London`. |
| `puid` | `int` | `0` | Runtime user ID (`PUID`). Defaults to `0` (`root`) for seamless access to Home Assistant `/media` and `/share` mounts. |
| `pgid` | `int` | `0` | Runtime group ID (`PGID`). Defaults to `0` (`root`). |
| `api_key` | `password` | `""` | Optional static admin API key (`Authorization: Bearer <key>` or `X-Api-Key`). |
| `use_cf_bypass` | `bool` | `true` | Enable the built-in Chromium/SeleniumBase Cloudflare bypasser for direct downloads. |

---

## Media & Share Access

Home Assistant's `/media` and `/share` directories are mapped read-write into the container. To save downloads directly into a shared library folder (e.g. for BookOrbit or Audiobookshelf), set `ingest_dir` to `/media/books` or `/share/books` in the app configuration.

---

## Persistence & Backups

All runtime state is persisted under `/data` and included in Home Assistant OS backups:

- `/data/config`: Shelfmark configuration, plugin settings, and user database
- `/data/books`: Default book/audiobook download destination
- `/data/logs`: Application and entrypoint logs (`shelfmark/`)
