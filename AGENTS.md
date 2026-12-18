# AGENTS.md

This file provides guidance to agents when working with code in this repository.

## Commands (Verified)

- **Check upstream releases:** `python scripts/check_upstream_updates.py` (use `--markdown` or `--check`).
- **Build add-on locally:** `cd <addon> && docker build -t <slug>-addon .` (always run from add-on directory).
- **Local smoke test:** `python scripts/smoke_test.py <slug>...` (builds, runs, checks HTTP readiness, and prunes test containers/volumes/images; use `--all` or `--no-prune` as needed).
- **Verify release versioning:** Check `<addon>/config.yaml`, `<addon>/updater.json`, and `UPSTREAM.md`.

## Non-Obvious Repo Map

- Root directories (`securo/`, `audiobookshelf/`, etc.): Independent add-on packages built directly by Home Assistant OS.
- `scripts/check_upstream_updates.py`: Central GitHub API checker comparing upstream releases against local configurations.
- `UPSTREAM.md`: Source of truth for pinned upstream versions, add-on packaging revisions, and patch status.
- `patches/`: Vendor patches re-applied during upstream synchronization (see `UPSTREAM.md`).
- `repository.yaml`: Home Assistant Add-on Store metadata.

## Invariants & Footguns

- **Docker Build Context:** Never build from repository root. The build context must always be the specific add-on directory (`cd <addon> && docker build ...`).
- **Mandatory Smoke Testing:** Always smoke test every updated or modified add-on locally (`docker build` + `docker run` verifying container startup, logs, and HTTP responsiveness) before considering the update complete.
- **Versioning Policy:** Always use `<upstream_version>-ha` (e.g. `1.37.5-ha`). If a fix or repackaging is made on the same upstream version, append a sequential number: `<upstream_version>-ha<N>` (e.g. `1.37.5-ha1`, `1.37.5-ha2`). Bumping `version` in `config.yaml` prompts HAOS users to update.
- **Data Persistence:** All runtime state, databases, and uploaded files must reside in `/data` (persisted and captured by HAOS backups).
- **Bashio Stubs:** Add-ons extending upstream third-party base images must bundle `bashio_stub.sh` and `with-contenv` so `#!/usr/bin/with-contenv bashio` executes in local Docker smoke tests.
- **Strict Direct Ports (Zero Ingress):** Ingress is strictly forbidden across all add-ons in this repository. Every add-on must run exclusively on dedicated host ports (`ports:` mapped, never `ingress: true` or `ingress_port`). The web interface must always use direct host port routing (`webui: "http://[HOST]:[PORT:<port>]/"`).
- **Securo Source & Alpine Constraints:** Securo builds from source on Alpine musl with bundled PostgreSQL 16, pgvector, Redis, and Celery. Refer to [securo/ARCHITECTURE.md](securo/ARCHITECTURE.md) for pyproject exclusions (`fastembed`), uv lockfile commands, and the upstream sync checklist.
- **Git Guardrail:** NEVER run `git commit` or `git push` without explicit user permission.

## Where Changes Go

- **New Add-on:** Scaffold `<slug>/` with `config.yaml` (direct port mapping, `ingress: false`), `Dockerfile`, `run.sh`, `bashio_stub.sh`, `with-contenv`, `updater.json`, `DOCS.md`, `README.md`, `CHANGELOG.md`, `icon.png`, `logo.png`. Register in `scripts/check_upstream_updates.py`, `UPSTREAM.md`, `README.md`.
- **Upstream Syncs:** Update `BUILD_FROM` / version in Dockerfile and config.yaml, re-apply patches if needed, and update [UPSTREAM.md](UPSTREAM.md).
- **Securo Architecture & Syncs:** See [securo/ARCHITECTURE.md](securo/ARCHITECTURE.md) on demand for deep architecture constraints, lockfile workflows, and troubleshooting.
- **Changelogs:** Record every release bump in `<addon>/CHANGELOG.md` under `## <upstream_version>-ha[N]`.
