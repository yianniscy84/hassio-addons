# Home Assistant App: FlareSolverr — Documentation

[FlareSolverr](https://github.com/FlareSolverr/FlareSolverr) is a proxy server to bypass Cloudflare and DDoS-GUARD protection using headless Chromium.

---

## Access & Integration

FlareSolverr runs on direct host port `8191`:

```text
http://<your-ha-ip>:8191
```

To connect it to Jackett, Prowlarr, or Shelfmark:
- **Jackett**: In the Jackett UI, set **FlareSolverr API URL** to `http://<your-ha-ip>:8191`.
- **Prowlarr**: Go to **Settings → Indexers → + (Add Proxy) → FlareSolverr**, and set **Host** to `http://<your-ha-ip>:8191/`.
- **Shelfmark**: If using external bypasser mode, set `EXT_BYPASSER_URL` to `http://<your-ha-ip>:8191`.

> **Note:** FlareSolverr is an HTTP JSON API (`POST /v1`, `GET /health`). Opening `http://<your-ha-ip>:8191/` in a browser returns a JSON welcome status rather than a web dashboard.

---

## Configuration Options

| Option | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `log_level` | `list` | `"info"` | Log verbosity (`debug`, `info`, `warning`, `error`). |
| `log_html` | `bool` | `false` | Log full HTML responses when debugging. |
| `disable_media` | `bool` | `false` | Disable loading images, CSS, and fonts in Chromium to save bandwidth. |
| `browser_wait_timeout` | `int` | `1` | Seconds to wait for the browser to reach an expected page state on each attempt. |
| `test_url` | `str` | `"https://www.google.com"` | URL requested on startup to verify Chromium works. |
| `proxy_url` | `str` | `""` | Optional default upstream proxy URL (e.g. `http://proxy:8080`). |
| `timezone` | `str` | `""` | Container timezone, e.g. `America/New_York` or `Europe/London`. |
