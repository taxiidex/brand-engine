#!/bin/bash
# Pull the latest Brand Engine image from GHCR and restart only this container.
set -e
cd /www/dockerdata/brand-engine
docker compose pull
docker compose up -d
docker image prune -f >/dev/null
docker compose ps
