# SilverBullet Add-on Documentation

[SilverBullet](https://silverbullet.md) is a lightweight, browser-based Markdown workspace and personal wiki that reads and writes plain `.md` files directly from disk.

## Access

Open the Web UI directly on host port `3005`:

```text
http://<home-assistant-host>:3005/
```

Ingress is disabled by design.

## Configuration

| Option | Default | Description |
| :--- | :--- | :--- |
| `folder` | `/data/space` | Directory containing your Markdown notes. Point this at `/share/obsidian` (or another `/share` folder) to open an existing Obsidian vault. |
| `user` | `""` | Optional username for basic authentication. |
| `password` | `""` | Optional password for basic authentication (required together with `user`). |
| `read_only` | `false` | Run SilverBullet in read-only mode. |
| `index_page` | `index` | Default page opened when visiting the root URL. |
| `url_prefix` | `""` | Optional URL path prefix when hosted behind a reverse proxy. |
| `timezone` | `""` | Optional IANA timezone (e.g. `Europe/Athens`). |

## Persistence

By default, notes are stored under `/data/space`, which is included in Home Assistant backups. If you configure `folder` under `/share`, back up `/share` separately or sync it via Samba/Syncthing/Git.
