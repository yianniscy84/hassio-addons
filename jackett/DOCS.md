# Home Assistant App: Jackett — Documentation

[Jackett](https://github.com/Jackett/Jackett) works as a proxy server: it translates queries from apps (Shelfmark, Sonarr, Radarr, Lidarr, Readarr, CouchPotato, etc.) into tracker-site-specific HTTP queries, parses the HTML or JSON response, and returns Torznab-compatible results.

---

## Access & Initial Setup

Jackett runs on direct host port `9117`:

```text
http://<your-ha-ip>:9117/
```

1. Open the web UI at `http://<your-ha-ip>:9117/`.
2. Add your indexers via **+ Add indexer**.
3. Copy your **API Key** and individual **Torznab Feed** URLs from the top of the Jackett dashboard to configure Shelfmark, Sonarr, Radarr, or other `*arr` apps.

---

## Configuration Options

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `log_requests` | `bool` | `false` | Log all HTTP requests and responses (`--Logging`). |
| `tracing` | `bool` | `false` | Enable verbose debug tracing (`--Tracing`). |
| `ignore_ssl_errors` | `bool` | `false` | Ignore invalid SSL certificates when querying trackers (`--IgnoreSslErrors`). |
| `timezone` | `str` | `""` | Container timezone, e.g. `America/New_York` or `Europe/London`. |

---

## Persistence & Backups

All Jackett configuration (`ServerConfig.json`), indexer definitions (`Indexers/`), API keys, and logs are stored in `/data/config` (with XDG runtime data in `/data/xdg`), which is automatically persisted across app restarts, updates, and Home Assistant OS backups. Home Assistant's `/media` and `/share` directories are also mapped read-write for optional blackhole `.torrent` output.
