# Home Assistant Add-on: Vaultwarden

## Overview

[Vaultwarden](https://github.com/dani-garcia/vaultwarden) is an alternative implementation of the Bitwarden server API written in Rust. It is fully compatible with upstream Bitwarden clients (mobile apps, browser extensions, desktop apps, CLI, and Web Vault) while consuming minimal memory and CPU resources.

---

## Important: Secure Context (HTTPS) Requirement

Bitwarden clients and the Web Vault use the browser's native **WebCrypto API** (`crypto.subtle`) to encrypt and decrypt your vault data locally before transmission. Modern web browsers strictly disable the WebCrypto API over insecure connections.

- **Localhost:** Accessing `http://localhost:8000` or `http://127.0.0.1:8000` is treated as a secure context by browsers.
- **LAN IP or Hostname:** Accessing via raw HTTP (e.g., `http://192.168.1.50:8000` or `http://homeassistant.local:8000`) **will disable WebCrypto** and prevent logging in.
- **Production Solution:** For remote access, mobile devices, and browser extensions, place Vaultwarden behind an SSL-terminating reverse proxy (e.g., Nginx Proxy Manager add-on, Cloudflare Tunnel, Caddy, or Tailscale) and configure your public URL in the `domain` option (e.g., `https://vault.myhome.com`).

---

## Quick Start

1. Start the add-on from the Home Assistant Add-on Store.
2. Open the Web Vault in your browser:
   - If accessed locally: `http://localhost:8000`
   - If behind a reverse proxy: `https://your-domain.com`
3. Click **Create Account** to register your primary user account.
4. (Recommended) After creating your account, open the add-on **Configuration** tab in Home Assistant, set `signups_allowed: false`, and restart the add-on to keep your vault private.

---

## Configuration Options

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `domain` | string | `""` | Public URL of your Vaultwarden instance (e.g., `https://vault.example.com`). Required for Bitwarden Send, email invites, and WebAuthn/FIDO2. |
| `admin_token` | password | `""` | Secret token to access `/admin`. Leave empty to keep the admin portal disabled. |
| `signups_allowed` | boolean | `true` | Allow new user registrations. Set to `false` after creating your account. |
| `signups_verify` | boolean | `false` | Require email verification before new users can log in (requires SMTP). |
| `signups_domains_whitelist` | string | `""` | Comma-separated list of allowed email domains for registration. |
| `invitations_allowed` | boolean | `true` | Allow organization admins to invite users even when public signups are disabled. |
| `show_password_hint` | boolean | `false` | Allow master password hints to be displayed. |
| `emergency_access_allowed` | boolean | `true` | Enable Bitwarden emergency access feature. |
| `websocket_enabled` | boolean | `true` | Enable real-time WebSocket notifications for instant multi-device sync. |
| `log_level` | string | `"info"` | Logging verbosity (`trace`, `debug`, `info`, `warn`, `error`). |
| `db_url` | password | `""` | External PostgreSQL or MySQL database connection string. Leave empty for built-in SQLite. |
| `smtp_host` | string | `""` | SMTP mail server hostname for sending emails. |
| `smtp_from` | string | `""` | Outgoing sender email address (e.g., `vault@example.com`). |
| `smtp_from_name` | string | `"Vaultwarden"` | Display name for outgoing system emails. |
| `smtp_port` | integer | `587` | SMTP port (e.g., `587`, `465`, or `25`). |
| `smtp_security` | string | `"starttls"` | SMTP security mode (`starttls`, `force_tls`, or `off`). |
| `smtp_username` | string | `""` | Username for SMTP authentication. |
| `smtp_password` | password | `""` | Password or App Password for SMTP authentication. |

---

## Connecting Bitwarden Clients

You can connect any official Bitwarden application:
1. Open the Bitwarden Mobile App, Browser Extension, or Desktop App.
2. On the login screen, click the **Settings / Gear icon** (usually top-left or bottom-left).
3. Under **Self-hosted Environment**, set the **Server URL** to your Vaultwarden URL:
   ```
   https://vault.example.com
   ```
4. Save and log in with your credentials.

---

## Admin Portal (`/admin`)

To enable the administrator portal:
1. Set a strong password in the `admin_token` configuration option.
2. Restart the add-on.
3. Navigate to `https://vault.example.com/admin` and log in with your admin token.
4. From the admin panel, you can manage users, view active sessions, and test SMTP email delivery.

---

## Backups & Storage

All persistent data is stored in `/data`:
- `db.sqlite3` (SQLite database)
- `rsa_key.pem` and `rsa_key.pub.pem` (Token signing keys)
- `attachments/` (Encrypted item attachments)
- `sends/` (Bitwarden Send data)
- `config.json` (Admin panel configuration overrides)

The add-on specifies `backup: hot`, ensuring standard Home Assistant snapshots cleanly back up your vault without taking the service offline.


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
