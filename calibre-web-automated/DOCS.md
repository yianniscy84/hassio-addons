# Home Assistant Add-on: Calibre-Web-Automated — Documentation

[Calibre-Web-Automated](https://github.com/crocodilestick/Calibre-Web-Automated) (CWA) is a self-hosted e-book library and automated ingestion server that pairs Calibre-Web with Calibre's conversion, metadata enforcement, and Kobo/KOReader sync tools.

---

## Table of Contents

1. [Initial Setup & Default Credentials](#initial-setup--default-credentials)
2. [Storage & Book Ingestion](#storage--book-ingestion)
3. [Configuration Options](#configuration-options)
4. [Kobo, KOReader & OPDS Clients](#kobo-koreader--opds-clients)
5. [Data Backup & Persistence](#data-backup--persistence)

---

## Initial Setup & Default Credentials

1. Start the add-on from the Home Assistant Add-on Store.
2. Open the web interface at `http://<your-ha-ip>:8083/`.
3. Log in with the default administrator credentials:
   - **Username:** `admin`
   - **Password:** `admin123`
4. Immediately change the default password in **Admin → Users** after your first login.

> [!NOTE]
> The first startup initializes `app.db`, checks Calibre binaries, and creates an empty Calibre `metadata.db` in `/calibre-library` (if one does not already exist). Allow 30–60 seconds on initial boot.

---

## Storage & Book Ingestion

By default, all persistent data is stored under `/data` and automatically included in Home Assistant backups:

| Container Path | Default Host/HA Path | Purpose |
| :--- | :--- | :--- |
| `/config` | `/data/config` | `app.db`, logs, processed book archive, Calibre plugins |
| `/calibre-library` | `/data/calibre-library` | Main Calibre library (`metadata.db` + book files) |
| `/cwa-book-ingest` | `/data/cwa-book-ingest` | Drop folder for automatic book conversion & import |

The add-on also mounts Home Assistant's `/media` and `/share` directories in read/write mode. If you want to manage your library or drop books via Samba/SSH/FTP, set `library_path` (e.g., `/media/calibre-library`) or `ingest_path` (e.g., `/media/calibre-ingest`) in the add-on **Configuration** tab.

> [!TIP]
> Files placed in the **ingest** folder are automatically processed, converted if configured, imported into the Calibre library, and removed from the ingest folder.

---

## Configuration Options

| Option | Default | Description |
| :--- | :--- | :--- |
| `library_path` | `/data/calibre-library` | Directory symlinked to `/calibre-library`. Can point to `/data/...`, `/media/...`, or `/share/...`. |
| `ingest_path` | `/data/cwa-book-ingest` | Directory symlinked to `/cwa-book-ingest` for automatic book ingestion. |
| `timezone` | `""` | Optional IANA timezone (e.g., `Europe/London`, `America/New_York`). |
| `puid` | `1000` | User ID used by internal services for file ownership. |
| `pgid` | `1000` | Group ID used by internal services for file ownership. |
| `network_share_mode` | `false` | Set to `true` if `library_path` or `ingest_path` is on an SMB/NFS network share (skips recursive `chown` and adjusts SQLite locking). |
| `disable_library_automount` | `false` | Set to `true` to skip CWA's automatic library detection/mount script on startup. |
| `hardcover_token` | `""` | Optional [Hardcover](https://hardcover.app/) API token for metadata/sync integration. |

---

## Kobo, KOReader & OPDS Clients

- **Web UI & Reader:** `http://<your-ha-ip>:8083/`
- **OPDS Catalog:** `http://<your-ha-ip>:8083/opds`
- **Kobo Sync:** Configure your Kobo's `api_endpoint` to point to `http://<your-ha-ip>:8083/kobo/<your-token>`.
- **KOReader Sync:** Download the bundled `koplugin.zip` from CWA's UI settings and configure the sync server URL to `http://<your-ha-ip>:8083/`.

---

## Data Backup & Persistence

All configuration (`app.db`, user accounts, Calibre plugins) lives in `/data/config`, and by default your library and ingest folders also live under `/data`, so Home Assistant snapshots capture everything automatically. If you store your library under `/media` or `/share`, back up those directories separately.
