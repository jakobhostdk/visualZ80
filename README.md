# visualZ80

A single-page phosphor-lab Z80 visualization. Served as static HTML from nginx.

## Run locally

```bash
open index.html
# or
docker build -t visualz80 . && docker run --rm -p 8080:80 visualz80
```

## Deploy

Pushes to `main` build and deploy to the Hetzner swarm at
[visualz80.traeck.it](https://visualz80.traeck.it) via
`.github/workflows/deploy.yml`.

### One-time setup

1. **DNS.** Point `visualz80.traeck.it` (A/AAAA) at the swarm server.
2. **GitHub secrets** on the repo:
   - `SWARM_HOST` — e.g. `fixit.traeck.it`
   - `SWARM_USER` — e.g. `jaho`
   - `SWARM_SSH_KEY` — private SSH key authorized on the swarm
   - `SWARM_KNOWN_HOSTS` — output of `ssh-keyscan <SWARM_HOST>`
3. **GHCR image visibility** — after the first run, make
   `ghcr.io/jakobhostdk/visualz80` public (or keep it private; the workflow
   passes `--with-registry-auth` either way).

### How a release flows

1. Push to `main`.
2. Workflow builds `ghcr.io/jakobhostdk/visualz80:<sha>` and pushes to GHCR.
3. SSH to the swarm, `docker login ghcr.io`, `docker stack deploy
   --with-registry-auth` with `VISUALZ80_IMAGE` pinned to the SHA.
4. Traefik on the swarm (router priority 100000, `websecure`,
   `cloudflare` resolver) serves it over TLS.

Rollback: revert the commit, or re-run the workflow against an older SHA.
