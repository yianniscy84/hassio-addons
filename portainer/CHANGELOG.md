# Changelog

## 2.45.6-ha1

- Add Home Assistant UI translations (`translations/en.yaml`).

## 2.45.6-ha

- Initial Home Assistant OS add-on release packaging `portainer/portainer-ce:2.45.6` on Alpine 3.21
- Direct host port mappings (`9000` HTTP, `9443` HTTPS, `8001` Edge Agent tunnel) with `ingress: false`
- Enabled `docker_api: true` for `/var/run/docker.sock` access and persistent `/data/portainer` storage
