# Home Assistant Add-on: Rhyolite

Lightweight, self-hosted, browser-based Markdown knowledge base designed as a plain-file sibling to Obsidian.

## Setup

1. Install and start the **Rhyolite** add-on.
2. Click **Open Web UI** (routes directly to `http://<HA-HOST>:8090/`, no Ingress).
3. By default, vaults live inside `/share/rhyolite` (accessible via Samba/Syncthing/SSH on Home Assistant OS).

### Using an Existing Obsidian Vault

- **Single vault:** Set **Single Vault Directory** (`vault_dir`) to `/share/obsidian` (or your vault's path under `/share`).
- **Multiple vaults:** Place each vault as a subfolder inside `/share/rhyolite` (for example `/share/rhyolite/Personal` and `/share/rhyolite/Work`). Rhyolite discovers them automatically in the sidebar vault switcher.

## Configuration

| Option | Default | Description |
| :--- | :--- | :--- |
| `vaults_dir` | `/share/rhyolite` | Parent directory for multi-vault discovery |
| `vault_dir` | `""` | Optional single-vault path override (e.g. `/share/obsidian`) |
| `auth_secret` | `""` | Cookie signing secret (auto-generated and persisted under `/data/auth_secret` when empty) |
| `auth_cookie_secure` | `false` | Set `true` when behind HTTPS |
| `read_only` | `false` | Disable all write operations and editing UI |

## Security Note

Authentication and multi-user accounts (`admin`/`member` roles with optional per-user vault directories) are configured directly in the Rhyolite UI and persisted in `/data/auth.json`. If you expose Rhyolite outside your trusted LAN (via Nginx Proxy Manager, Cloudflare Tunnel, etc.), create an admin account in Settings and enable `auth_cookie_secure: true` for HTTPS.
