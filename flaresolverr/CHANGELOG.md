# Changelog

## 3.5.2-ha

- Initial release of the FlareSolverr Home Assistant OS app.
- Upstream version: FlareSolverr `v3.5.2` (`ghcr.io/flaresolverr/flaresolverr:v3.5.2`).
- Exposes HTTP API directly on port `8191` (`ingress: false`, `watchdog: http://[HOST]:[PORT:8191]/health`).
- Runs headless Chromium as the unprivileged `flaresolverr` user under `dumb-init`.
