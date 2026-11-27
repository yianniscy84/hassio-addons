# Home Assistant Add-on: Plane — Documentation

[Plane](https://github.com/makeplane/plane) is an open-source, extensible project management platform.

---

## Table of Contents

1. [Initial Setup & First Login](#initial-setup--first-login)
2. [Configuration Options](#configuration-options)
3. [Backing Services Architecture](#backing-services-architecture)
4. [External Database & S3 Storage](#external-database--s3-storage)
5. [Reverse Proxy & Remote Access](#reverse-proxy--remote-access)
6. [Data Persistence & Backups](#data-persistence--backups)

---

## Initial Setup & First Login

1. Start the add-on from the Home Assistant Add-on Store.
2. Open the web interface at `http://homeassistant.local:8090/` (or `http://<your-ha-ip>:8090/`).
3. Complete the administrator onboarding by registering your root user and workspace name.
4. If accessing admin God Mode directly, always ensure the URL includes the **trailing slash**: `http://<your-ha-ip>:8090/god-mode/`.
5. Create your first project and invite team members!

---

## Configuration Options

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `domain_name` | `str` | `"homeassistant.local:8090"` | Hostname/IP and port used to access Plane (e.g. `homeassistant.local:8090` or `192.168.1.100:8090`). The port `:8090` ensures internal redirects don't bounce back to your Home Assistant dashboard on port 80. |
| `port` | `port` | `8090` | Host port mapped to Plane web interface. |
| `database_url` | `str` | `""` | Optional external PostgreSQL connection string. If blank, the bundled PostgreSQL 16 instance is used. |
| `redis_url` | `str` | `""` | Optional external Redis connection string. If blank, the bundled Redis instance is used. |
| `s3_endpoint_url` | `str` | `""` | Optional external S3 endpoint. If blank, the bundled MinIO storage instance is used. |
| `s3_bucket_name` | `str` | `""` | External S3 bucket name. |
| `s3_access_key` | `str` | `""` | External S3 access key. |
| `s3_secret_key` | `password` | `""` | External S3 secret key. |
| `s3_region` | `str` | `"us-east-1"` | S3 region. |

---

## Backing Services Architecture

Plane requires PostgreSQL, Redis, and S3-compatible object storage. The add-on provides all three out of the box:
- **PostgreSQL 16:** Runs locally and stores relational data in `/data/postgres`.
- **Redis:** Runs locally and provides caching, sessions, and Celery broker queues in `/data/redis`.
- **MinIO:** Runs locally on `127.0.0.1:9000` and stores file attachments and page assets in `/data/minio`.

---

## External Database & S3 Storage

If you run a dedicated PostgreSQL server or an S3 provider (AWS S3, Cloudflare R2, MinIO):
1. In the add-on **Configuration** tab, populate `database_url` and `s3_endpoint_url` (along with S3 credentials).
2. Save and restart the add-on.

---

## Reverse Proxy & Remote Access

To access Plane through Nginx Proxy Manager, Caddy, or Cloudflare Tunnels:
- Forward your domain (e.g., `https://plane.yourdomain.com`) to Home Assistant port `8090`.
- In add-on options, set `domain_name` to `plane.yourdomain.com`.
- Ensure WebSocket forwarding is enabled for real-time live collaboration:
  ```nginx
  proxy_set_header Upgrade $http_upgrade;
  proxy_set_header Connection "upgrade";
  proxy_set_header Host $host;
  ```

---

## Data Persistence & Backups

- All application data resides under `/data`:
  - `/data/postgres`: Database cluster (included in Home Assistant OS backups).
  - `/data/redis`: Redis persistent dumps.
  - `/data/minio`: Attachments, avatars, and file uploads.
  - `/data/plane_secret_key` & `/data/plane_live_key`: Cryptographic tokens.
- Restoring a Home Assistant backup restores the complete Plane workspace.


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
