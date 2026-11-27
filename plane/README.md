# Home Assistant Add-on: Plane

Open-source project management platform for issues, cycles, modules, roadmaps, and collaborative rich-text docs with direct port access and zero Ingress.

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


## Features

- **Issue Tracking:** Plan and track work with Kanban boards, list views, Gantt timelines, and calendar views.
- **Cycles & Modules:** Manage sprints (Cycles) and project milestones (Modules).
- **Collaborative Pages:** Rich text documentation with slash commands, sub-pages, and live co-editing.
- **Real-Time Live Collaboration:** WebSocket-driven live presence and instant updates.
- **Self-Contained Architecture:** Embedded PostgreSQL 16, Redis, and MinIO object storage—runs out of the box with zero external dependencies.
- **Direct Port Access (Zero Ingress):** Accessible directly on port `8090` without Home Assistant Ingress session limitations.

## Installation

1. Add this repository to your Home Assistant Add-on Store:
   ```
   https://github.com/yianniscy84/hassio-addons
   ```
2. Find **Plane** in the add-on store and click **Install**.
3. (Optional) Configure options under the **Configuration** tab (e.g., your domain or external database/S3).
4. Start the add-on and open the Web UI at `http://<your-ha-ip>:8090/`.

## Documentation

See the full [Documentation](DOCS.md) for configuration options, reverse proxies, and backup details.
