# Changelog

## 3.8.56-ha

- Sync with upstream OmniRoute v3.8.56 (from v3.8.55)
- Pin `BUILD_FROM` to `diegosouzapw/omniroute:3.8.56` instead of `:latest` for reproducible builds
- Upstream: API key group model rules now also apply to combos, `/v1/search`, `/v1/web/fetch`, and other `/v1` routes

## 3.8.55-ha2

- Fix: Stop overriding empty `initial_password` with `"omniroute"` in `run.sh` so upstream's `CHANGEME` default matches the login screen
- Docs: Clarify in `README.md`, `DOCS.md`, and `translations/en.yaml` that `initial_password` only applies on first startup and defaults to `CHANGEME`

## 3.8.55-ha1

- Fix: Switch `Dockerfile` package installation from `apt-get` to `apk add --no-cache` (`valkey`, `valkey-cli`, `openssl`, etc.) to match upstream `diegosouzapw/omniroute:latest` migrating to a Wolfi base image
- Fix: Remove unsupported `armv7` from `config.yaml` `arch` (upstream only publishes `amd64` and `arm64`)

## 3.8.55-ha

- Sync with upstream OmniRoute v3.8.55 (from v3.8.54)
- Upstream: 201 features, 660 bug fixes, and 20 performance improvements across provider integrations

## 3.8.54-ha

- Sync with upstream OmniRoute v3.8.54 (from v3.8.53)
- Upstream providers: Official "Sign in with ChatGPT" provider (`chatgpt`, PKCE + live model discovery), MiniMax Code (managed gateway + dashboard device-code sign-in), RenderHour (images, video, speech), MegaBrain (dual auth), EmpirioLabs, ParalonCloud, deAPI, Replicate chat, Cerebrium, Hetzner Inference, Grokified
- Upstream features: Native `opencode-server` executor, Microsoft 365 Copilot work/school sign-in, GitHub Copilot embeddings, Gemini Lyria 3 music models, custom JSON API provider enhancements
- Upstream fixes: Over 580 bug fixes and performance improvements across 370+ provider integrations

## 3.8.53.0

- Sync with upstream OmniRoute v3.8.53
- Upstream: Keak CI UI Kit dashboard redesign, billing cost centers with temporal API keys, Gemini prompt cache mode setting, Copilot quota state detection, Bifrost sidecar fast-path, sing-box embedded service
- Upstream fixes: Over 580 bug fixes and performance improvements across 370+ provider integrations

## 3.8.52.0

- Adoption of standardized `<upstream_version>.<addon_revision>` versioning scheme
- Aligned add-on version with upstream OmniRoute v3.8.52

## 0.3.8

- Sync with upstream OmniRoute v3.8.52 (`:latest` image)
- Upstream: 375 providers, 1,475 model IDs, per-model concurrency caps, smart reasoning field strip/retry
- Fix stale BUILD_VERSION in Dockerfile

## 0.3.7

- Add `webui` directive to restore "Open Web UI" button in Home Assistant

## 0.3.6

- Remove ingress support (no more HA sidebar access)
- Remove nginx — app accessed directly on port 20128
- Update DOCS.md to remove ingress references

## 0.3.5

- Fix sidebar icon: use `mdi:api` instead of invalid `mdi:route`

## 0.3.3

- Install nginx, curl, tzdata in Dockerfile
- Start nginx in run.sh before OmniRoute
- Set ENTRYPOINT instead of CMD to override image entrypoint
- Set OMNIROUTE_BASE_PATH and NEXT_PUBLIC_BASE_URL for reverse proxy

## 0.3.2

- Run addon as root (standard HAOS behavior) to fix EACCES permission errors
- Fix /data ownership — chown in Dockerfile for fresh builds

## 0.3.1

- Chown /data to node user in Dockerfile
- Simplify Redis startup (drop pidfile)

## 0.3.0

- Run all Dockerfile setup as root before switching to node

## 0.2.0

- Switch to pre-built OmniRoute image (diegosouzapw/omniroute:latest) — build from source OOM'd on HA devices
- Bundled Redis via apt-get (Debian-based image)
- Ingress support (HA sidebar access)
- Minimal config surface: initial_password, require_api_key, auth_cookie_secure
- Bashio stubs for local Docker testing
