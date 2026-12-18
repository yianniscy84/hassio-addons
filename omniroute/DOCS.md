OmniRoute is a free, open-source AI gateway that routes LLM requests through one OpenAI-compatible endpoint. It supports 350+ providers (90+ free), 1200+ models, and works with Claude Code, Codex, Cursor, OpenCode, Cline, Copilot, and any OpenAI-compatible tool.

## Features

- **350+ providers** — Claude, GPT, Gemini, DeepSeek, Kimi, and hundreds more
- **1200+ models** — including free tiers (~1.5B tokens/month)
- **Auto-fallback routing** — seamless failover across providers and models
- **19 routing strategies** — priority, weighted, round-robin, cost-optimized, auto, and more
- **Dashboard UI** — full management interface for providers, keys, and routing
- **OpenAI-compatible API** — drop-in replacement for any tool that supports OpenAI
- **MCP & A2A** — agent protocol support for AI tool chains
- **Compression** — RTK + Caveman compression saves 15–95% tokens

## Configuration

### Addon Options

| Option | Description | Default |
|---|---|---|
| `initial_password` | Admin password for the dashboard (applied on first startup only; change afterwards in **Dashboard → Settings → Security**). | `CHANGEME` |
| `require_api_key` | Require API key for all /v1/* proxy requests. | `false` |
| `auth_cookie_secure` | Set Secure flag on cookies (enable behind HTTPS). | `false` |

### After Installation

1. Open OmniRoute on port 20128 of your Home Assistant host
2. Log in with the password you set in addon options (default: `CHANGEME`)
3. Go to **Dashboard → Providers** to add provider API keys
4. Point your tools at `http://<ha-host>:20128/v1`

### Zero-Config Start

OmniRoute works immediately with free providers — no API keys required:

```bash
curl http://localhost:20128/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{"model":"auto","messages":[{"role":"user","content":"Hello!"}]}'
```

## Connecting Your Tools

### Claude Code
```bash
omniroute setup-claude
```

### Codex CLI
```bash
omniroute setup-codex
```

### Any OpenAI-compatible tool
Set the base URL to `http://<ha-host>:20128/v1` — no special setup needed.

## Accessing the App

After installation, OmniRoute is available on **port 20128** of your Home Assistant host (dashboard + API).

## Data Persistence

All configuration, API keys, and database are stored in `/data` (persistent HAOS volume). Back up this directory to preserve your settings.

## Support

- [GitHub Repository](https://github.com/diegosouzapw/OmniRoute)
- [Documentation](https://github.com/diegosouzapw/OmniRoute/wiki)
- [Discord Community](https://discord.gg/omniroute)
- [Telegram](https://t.me/omniroute)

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
