# Home Assistant App: BookOrbit — Documentation

[BookOrbit](https://github.com/bookorbit/bookorbit) is a self-hosted library management and reading platform for ebooks, PDFs, audiobooks, and comics with built-in readers, Kobo/KOReader sync, and OPDS support.

## Access & First-Run Setup

BookOrbit runs on direct host port `3000`:

```text
http://<home-assistant-host>:3000/
```

On first launch, BookOrbit asks for a **Setup token** to create the initial administrator account. Check the app's **Log** tab for:

```text
[INFO]  Initial setup token (for first-run admin setup): <token>
```

Alternatively, you can set a custom `setup_bootstrap_token` in the app configuration.

## Configuration

| Option | Default | Description |
| --- | --- | --- |
| `app_url` | `""` | External/public URL used for emails and Kobo sync endpoints (defaults to `http://localhost:3000` when empty). |
| `books_path` | `"/data/books"` | Library root directory inside the container (`/books` is symlinked here). You can also point this to `/media/...` or `/share/...`. |
| `database_url` | `""` | Optional external PostgreSQL DSN (`uuid-ossp`, `pg_trgm`, and `vector` extensions required). Leave empty to use bundled PostgreSQL 18 in `/data/postgres`. |
| `setup_bootstrap_token` | `""` | Optional custom setup token for first-run admin creation. Leave empty to auto-generate one and print it to the app logs. |
| `disable_local_auth` | `false` | Disable username/password sign-in once an OIDC administrator is configured. |
| `log_level` | `"info"` | Server log level (`debug`, `info`, `warn`, or `error`). |

## Persistence

All runtime state is stored under `/data`:

- `/data/postgres`: Bundled PostgreSQL 18 database cluster
- `/data/covers`, `/data/book-bucket`: Covers and uploaded/managed books
- `/data/books`: Default library folder
- `/data/.secrets`: Auto-generated JWT and encryption secrets
