#!/usr/bin/env bash
# Deploy the static site to https://salah.elwazir.org (self-hosted Caddy).
set -euo pipefail
cd "$(dirname "$0")/.."

SLUG=salah
HOST=admin@ssh.elwazir.org
DEST=/mnt/ZFS/elwazir-apps/www/$SLUG
SSH_CMD='ssh -o ProxyCommand="cloudflared access ssh --hostname %h"'

OUT=$(mktemp -d)
trap 'rm -rf "$OUT"' EXIT

# Plain HTML app: copy only the runtime files.
cp index.html manifest.json sw.js translations.js favicon.ico "$OUT"/
cp -R icons "$OUT"/icons
chmod -R u=rwX,go=rX "$OUT"  # mktemp dirs are 700; the web server must read them

[ -f "$OUT/index.html" ] || { echo "index.html missing, refusing to deploy" >&2; exit 1; }

eval "$SSH_CMD" "$HOST" "mkdir -p '$DEST'"
rsync -az --delete --exclude='.*' -e "$SSH_CMD" "$OUT"/ "$HOST:$DEST/"
echo "Deployed to https://$SLUG.elwazir.org/"
