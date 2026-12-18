# Portainer Home Assistant Add-on

Manage Docker containers, images, volumes, networks, logs, and disk usage on your Home Assistant OS host using **Portainer Community Edition**.

---

## ⚠️ Protection Mode & Docker Socket Access

> **Protection Mode must be disabled to manage local HAOS containers.**
> Portainer requires access to `/var/run/docker.sock` (`docker_api: true`).
> 1. Install the add-on.
> 2. On the add-on **Info** tab, turn **OFF** **Protection mode**.
> 3. Start the add-on and open **`http://<your-ha-host>:9000/`** (or **`https://<your-ha-host>:9443/`**).

> **Warning:** Portainer has full control over every container on your Home Assistant OS host (including Home Assistant Core and Supervisor). Avoid stopping, modifying, or deleting Home Assistant system containers.

---

## 🔐 Initial Admin Setup (5-Minute Window)

When you first start Portainer, you have **5 minutes** to open the Web UI and create your initial administrator account. If Portainer times out before you create an account, simply restart the add-on to reset the 5-minute window.

---

## 🌐 Ports

| Container Port | Host Port | Description |
| :--- | :--- | :--- |
| `9000/tcp` | `9000` | Portainer HTTP Web UI & API (`webui`) |
| `9443/tcp` | `9443` | Portainer HTTPS Web UI & API (self-signed cert) |
| `8000/tcp` | `8001` | Portainer Edge Agent tunnel server |

---

## ⚙️ Configuration Options

| Option | Default | Description |
| :--- | :--- | :--- |
| `timezone` | `""` | Container timezone (e.g., `Europe/Athens`, `America/New_York`). |
| `log_level` | `info` | Portainer log verbosity (`debug`, `info`, `warn`, `error`). |
| `http_enabled` | `true` | Enable HTTP listener on port `9000`. Set to `false` for HTTPS-only on port `9443`. |
