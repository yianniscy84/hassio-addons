# Changelog

## 3.11.0-ha1

- Add `translations/en.yaml` for user-friendly option labels and descriptions in the Home Assistant OS UI.

## 3.11.0-ha

- Initial Home Assistant add-on release packaging Nodum `v3.11.0` (`amd64`, `aarch64`).
- Bundles PostgreSQL 16 + `pgvector`, dual Redis 7 instances (cache + `noeviction` control), MinIO S3 storage, FastAPI backend, Celery worker/beat, Next.js standalone frontend, and Nginx reverse proxy in a single container.
- Direct host port `8088` mapped to container port `80` (no Ingress).
- All state and auto-generated secrets persist under `/data`.
