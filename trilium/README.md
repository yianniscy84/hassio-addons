# Home Assistant Add-on: Trilium

Hierarchical note-taking server with rich text, Markdown, code and canvas notes, full-text search, revisions, and the ETAPI for automation.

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

---

## Features

- **Hierarchical Notes:** Tree structure with cloning, note attributes, and per-note templates.
- **Multiple Note Types:** Rich text, Markdown, code (with syntax highlighting), canvas/diagrams, mermaid, and saved searches.
- **Full-Text Search:** Instant search across the whole tree, plus attribute-based queries.
- **Revisions & Backups:** Automatic note revisions and daily database backups in `/data/trilium-data/backup`.
- **ETAPI:** REST API for scripting and Home Assistant automations, with token management in the UI.
- **Encrypted Notes:** Optional per-note encryption with a separate password.
- **Sync-Ready:** Built-in sync server so desktop and mobile Trilium clients stay in step with this instance.

## Installation

1. Add this repository to your Home Assistant Add-on Store:
   ```
   https://github.com/yianniscy84/hassio-addons
   ```
2. Find **Trilium** in the add-on store and click **Install**.
3. (Optional) Adjust configuration options under the **Configuration** tab.
4. Start the add-on and click **Open Web UI** (access on port `8081`).

## Documentation

See the full [Documentation](DOCS.md) for first-run setup, the ETAPI, reverse proxy configuration, backups, and troubleshooting.
