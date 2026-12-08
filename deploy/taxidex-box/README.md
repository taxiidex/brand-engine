# Brand Engine on the Taxidex box

Brand Engine ran on box 1 at engine.taxidex.com from 16 Nov 2026. It was stopped on 8 Dec 2026 because nobody used it: no social accounts were connected and no posts were made. Postiz at social.taxidex.com does the live posting.

The running image was built from commit 9a2399c64 on `main`. The image is public at `ghcr.io/taxiidex/brand-engine:latest`.

## What stays on the box

- `/www/dockerdata/brand-engine/`: the real `docker-compose.yml` with keys, `.secrets`, `config/` and `uploads/` (168 files, about 220 MB).
- Database `brandengine` in the `taxidex-pg` container, plus a dump at `/www/dockerdata/brand-engine/brandengine-20261208.sql`.
- Temporal namespace `brandengine` and the nginx vhost for engine.taxidex.com.

The files in this folder are copies with every key and password replaced by `<set on box>`.

## Start it again

```bash
cd /www/dockerdata/brand-engine
docker compose up -d
```

If the image was deleted, `bash deploy.sh` pulls it again from ghcr.io first.
