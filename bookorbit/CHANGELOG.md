# Changelog

## 3.11.0-ha

- Initial release of the BookOrbit Home Assistant OS app.
- Upstream version: BookOrbit `v3.11.0` (`ghcr.io/bookorbit/bookorbit:3.11.0`).
- Bundles PostgreSQL 18 with `uuid-ossp`, `pg_trgm`, and `pgvector` in `/data/postgres`, with optional external `database_url` support.
- Persists all secrets, covers, book bucket, and default library directory under `/data`.
