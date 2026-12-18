# Portainer Home Assistant Add-on

[![Version](https://img.shields.io/badge/version-2.45.6--ha-blue.svg)](CHANGELOG.md)
[![Upstream](https://img.shields.io/badge/upstream-portainer%2Fportainer--ce-blue.svg)](https://github.com/portainer/portainer)

Web UI for inspecting and managing Docker containers, images, volumes, networks, logs, and disk usage on your Home Assistant OS host.

## Features

- **Full Container & Storage Visibility:** Inspect exact image sizes, container writable layers, volumes, and logs.
- **Persistent `/data/portainer` Storage:** Users, endpoints, and settings are stored in `/data` and included in HAOS backups.
- **Direct Host Ports:** `9000` (HTTP), `9443` (HTTPS), and `8001` (Edge Agent tunnel).

## Important

Disable **Protection mode** on the add-on **Info** tab before starting so Home Assistant Supervisor mounts `/var/run/docker.sock`. See [DOCS.md](DOCS.md) for full details.
