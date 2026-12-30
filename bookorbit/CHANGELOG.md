# Changelog

## 3.14.0-ha1

- Add Home Assistant UI translations (`translations/en.yaml`).

## 3.14.0-ha

- Sync with upstream BookOrbit v3.14.0 (`ghcr.io/bookorbit/bookorbit:3.14.0`)
- Upstream: Adds Discover page for books beyond your library (Audible/Goodreads suggestions)

## 3.13.0-ha

- Sync with upstream BookOrbit v3.13.0 (`ghcr.io/bookorbit/bookorbit:3.13.0`)

## 3.12.0-ha1

- Set `LIBRARY_BROWSE_ROOT` to `books_path` instead of `/books` so symlinked library paths (e.g. `/media/books`, `/share/books`, `/data/books`) can be browsed in the BookOrbit folder picker.

## 3.12.0-ha

- Sync with upstream BookOrbit v3.12.0 (`ghcr.io/bookorbit/bookorbit:3.12.0`)
- Upstream: Shareable `.storyguide` files across copies and servers, queued story guides and read-alouds, and Guide Hub publishing

## 3.11.0-ha1

- Log the auto-generated `SETUP_BOOTSTRAP_TOKEN` on startup so users can retrieve the first-run setup token from the app logs.
- Add optional `setup_bootstrap_token` configuration option.

## 3.11.0-ha

- Initial release of the BookOrbit Home Assistant OS app.
- Upstream version: BookOrbit `v3.11.0` (`ghcr.io/bookorbit/bookorbit:3.11.0`).
- Bundles PostgreSQL 18 with `uuid-ossp`, `pg_trgm`, and `pgvector` in `/data/postgres`, with optional external `database_url` support.
- Persists all secrets, covers, book bucket, and default library directory under `/data`.
