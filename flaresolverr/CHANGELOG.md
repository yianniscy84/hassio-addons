# Changelog

## 3.5.2-ha2

- Add Home Assistant UI translations (`translations/en.yaml`).

## 3.5.2-ha1

- Fix Chromium startup failure (`cannot connect to chrome ... from chrome not reachable`) under Home Assistant OS by patching `undetected_chromedriver/dprocess.py` to use `DEVNULL` instead of `PIPE` in `_start_detached` (preventing `SIGPIPE` when the detached launcher process exits).

## 3.5.2-ha

- Initial release of the FlareSolverr Home Assistant OS app.
- Upstream version: FlareSolverr `v3.5.2` (`ghcr.io/flaresolverr/flaresolverr:v3.5.2`).
- Exposes HTTP API directly on port `8191` (`ingress: false`, `watchdog: http://[HOST]:[PORT:8191]/health`).
- Runs headless Chromium as the unprivileged `flaresolverr` user under `dumb-init`.
