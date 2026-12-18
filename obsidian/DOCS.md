# Obsidian Home Assistant Add-on

Self-hosted **Obsidian** desktop workspace streamed to your browser via **Selkies** (WebRTC/WebCodecs HTML5 remote desktop), based on [`linuxserver/docker-obsidian`](https://github.com/linuxserver/docker-obsidian).

---

## ⚠️ First-Time Setup & Security

> **Change the default login credentials!**
> By default, HTTP Basic Auth is enabled with:
> - **Username:** `obsidian`
> - **Password:** `changeme`
>
> Open the add-on **Configuration** tab in Home Assistant and set your own `custom_user` and `password` before using or exposing the add-on.

### Accessing the Web UI (HTTPS Required)

- Open **`https://<your-ha-host>:3003/`** (clicking **Open Web UI** uses this URL).
- Selkies requires **HTTPS** because modern browsers restrict WebCodecs, WebRTC, and Clipboard APIs on plain HTTP non-localhost origins.
- On your first visit, accept the browser's self-signed certificate warning.
- Port **`3002`** (HTTP) is also exposed if you prefer to place an HTTPS-terminating reverse proxy (Nginx Proxy Manager, Caddy, Traefik) in front of the add-on.

---

## 📁 Markdown (`.md`) Vaults, Backups & Sync

Obsidian stores every note as a plain **`.md` (Markdown)** file inside your Vault folder (alongside a `.obsidian/` folder for plugins, themes, and settings)—there is no proprietary database.

### Where Your Files Live

| Path inside Obsidian | Location on Home Assistant | Backed up by HA? | Accessible via Samba / SSH? |
| :--- | :--- | :--- | :--- |
| `/config/Vaults` (symlink) | Configurable `vault_dir` (default **`/share/obsidian`**) | Full backups (when `share` is selected) | **Yes** (`/share/obsidian`) |
| `/config` | `/data/config` | **Yes** (always included in add-on backups) | No (internal add-on storage) |

### Syncing & AI / Gemini / MCP Integration

Because your notes are plain `.md` files in `/share/obsidian` (or your custom `vault_dir`):

- **Samba / Syncthing / Nextcloud / Git:** Mount `/share` from Home Assistant's **Samba Share** add-on or sync `/share/obsidian` with Syncthing or **Obsidian Git** (`git` is pre-installed inside the container).
- **Gemini CLI / Antigravity:** Point Gemini at your Samba-mounted or synced `/share/obsidian` folder to read, search, and edit `.md` files directly.
- **Obsidian Local REST API / MCP:** Install the **Local REST API** community plugin inside Obsidian (port `27124` is already mapped in `config.yaml`) to connect MCP clients or external tools directly to your live Obsidian instance.

---

## ⚙️ Configuration Options

| Option | Default | Description |
| :--- | :--- | :--- |
| `vault_dir` | `/share/obsidian` | Default folder for your Markdown vaults (linked at `/config/Vaults`). Set to `/data/vaults` if you prefer per-add-on HAOS backups. |
| `custom_user` | `obsidian` | Username for Selkies web login. **Change this!** Leave empty to disable auth on trusted LANs. |
| `password` | `changeme` | Password for Selkies web login. **Change this!** |
| `timezone` | `""` | Container timezone (e.g., `Europe/Athens`, `America/New_York`). |
| `disable_dev_shm_usage` | `true` | Passes `--disable-dev-shm-usage` to Obsidian/Electron so it runs reliably under Home Assistant OS's 64MB `/dev/shm` limit. |
