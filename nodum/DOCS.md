# Nodum Add-on Documentation

[Nodum](https://nodum.md) is an open-source, web-based knowledge base with Obsidian-style linked Markdown notes, backlinks, canvas, publishing, real-time collaboration, and a WebGL2 knowledge graph.

> **Resource notice:** Nodum is a full multi-service stack (PostgreSQL 16 + `pgvector`, 2x Redis 7, MinIO, FastAPI, Celery worker/beat, Next.js, and Nginx) bundled into a single add-on container. Expect a larger image size (~1.5 to 2.2 GB uncompressed) and higher RAM usage than lightweight Markdown tools like SilverBullet.

## Access

Open the Web UI directly on host port `8088`:

```text
http://<home-assistant-host>:8088/
```

Ingress is disabled by design.

## Configuration

| Option | Default | Description |
| :--- | :--- | :--- |
| `public_url` | `""` | External base URL (e.g. `http://homeassistant.local:8088` or `https://nodum.example.com`). Used for CORS, `FRONTEND_BASE_URL`, and `S3_PUBLIC_URL` (`<public_url>/s3`). Defaults to `http://localhost:8088` when empty. |
| `email_verification_required` | `false` | Require 6-digit email OTP verification on signup. Set to `true` only after configuring SMTP credentials below. |
| `email_providers` | `smtp` | Comma-separated email provider failover chain. |
| `email_from_address` | `noreply@localhost` | Sender address for verification/system emails. |
| `email_from_name` | `Nodum` | Sender display name. |
| `smtp_host` | `""` | Optional SMTP relay hostname. |
| `smtp_port` | `587` | SMTP server port. |
| `smtp_username` | `""` | SMTP username. |
| `smtp_password` | `""` | SMTP password. |
| `smtp_starttls` | `true` | Enable STARTTLS on SMTP connections. |
| `smtp_use_ssl` | `false` | Enable implicit SSL/TLS on SMTP connections. |
| `api_workers` | `2` | Number of Uvicorn API worker processes (`1` to `8`). |
| `celery_concurrency` | `2` | Celery worker concurrency (`1` to `8`). |
| `log_level` | `INFO` | Logging verbosity (`DEBUG`, `INFO`, `WARNING`, `ERROR`). |
| `ai_allow_private_base_urls` | `false` | Allow AI BYOK endpoints on private LAN addresses (e.g. Ollama). |
| `timezone` | `""` | Optional IANA timezone (e.g. `Europe/Athens`). |

## Persistence

All runtime state is stored under `/data` and captured by Home Assistant backups:
- `/data/postgres`: PostgreSQL 16 + `pgvector` data directory.
- `/data/redis`: Cache Redis persistence (`allkeys-lru`).
- `/data/redis-control`: Control-plane Redis persistence (`noeviction`).
- `/data/minio`: MinIO object storage for note attachments.
- `/data/secrets.env`: Auto-generated strong credentials (`SECRET_KEY`, `JWT_SECRET_KEY`, `POSTGRES_PASSWORD`, `MINIO_ROOT_USER`, `MINIO_ROOT_PASSWORD`, `AI_ENCRYPTION_KEY`).
