#!/usr/bin/env bash
# Démarre l'image et vérifie /, /info.php et /health.php.
# Usage : bash scripts/smoke-test.sh <image:tag> <version attendue>
set -euo pipefail
IMAGE="$1"; VERSION="$2"
CID=$(docker run -d -p 127.0.0.1::80 "$IMAGE")
trap 'docker rm -f "$CID" >/dev/null' EXIT
URL="http://$(docker port "$CID" 80/tcp | head -n1)"

SANTE=""
for _ in $(seq 1 20); do
  SANTE=$(curl -fsS "$URL/health.php" 2>/dev/null) && break
  sleep 1
done
echo "health.php : $SANTE"
grep -q '"status":"ok"' <<<"$SANTE" || { echo "ECHEC : statut différent de ok"; docker logs "$CID"; exit 1; }
grep -q "\"version\":\"$VERSION\"" <<<"$SANTE" || { echo "ECHEC : version attendue $VERSION"; exit 1; }
for page in / /info.php; do
  curl -fsS "$URL$page" | grep -q "$VERSION" || { echo "ECHEC : $page"; exit 1; }
  echo "$page : OK"
done
echo "Smoke test réussi pour $IMAGE"
