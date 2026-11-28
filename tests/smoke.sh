#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:?Usage: $0 <image-ref>}"
CTR="rsnapshot-smoke-$$"
VOL_SRC="rsnapshot-src-$$"
VOL_SNAP="rsnapshot-snap-$$"

cleanup() {
  docker rm -f "$CTR" >/dev/null 2>&1 || true
  docker volume rm -f "$VOL_SRC" "$VOL_SNAP" >/dev/null 2>&1 || true
}
trap cleanup EXIT

VER="$(docker run --rm "$IMAGE" -v 2>&1 || true)"
echo "rsnapshot version: ${VER}"
printf '%s' "$VER" | grep -qE 'rsnapshot [0-9]+\.[0-9]+'

docker volume create "$VOL_SRC" >/dev/null
docker volume create "$VOL_SNAP" >/dev/null
docker run --rm --user 0:0 -v "${VOL_SRC}:/source" -v "${VOL_SNAP}:/snapshots" --entrypoint sh "$IMAGE" -c '
  echo "snapshot-payload-ok" > /source/sample.txt
  chown -R 1000:1000 /source /snapshots
'

docker run -d --name "$CTR" \
  --read-only --tmpfs /tmp:uid=1000,gid=1000 \
  --cap-drop ALL --security-opt no-new-privileges:true \
  -v "${VOL_SRC}:/source:ro" \
  -v "${VOL_SNAP}:/snapshots" \
  -e RSNAPSHOT_INTERVAL=30 \
  "$IMAGE" >/dev/null

for _ in $(seq 1 30); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$CTR")"
  [ "$st" = "healthy" ] && break
  sleep 1
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$CTR")" != "healthy" ]; then
  docker logs "$CTR" || true
  exit 1
fi

[ "$(docker exec "$CTR" id -u)" = "1000" ]
docker exec "$CTR" test -f /snapshots/alpha.0/localhost/source/sample.txt
grep -q "snapshot-payload-ok" <(docker exec "$CTR" cat /snapshots/alpha.0/localhost/source/sample.txt)

if docker exec -e RSNAPSHOT_CONF_PATH=/nonexistent "$CTR" /usr/local/bin/rsnapshot-healthcheck; then
  echo "ERROR: healthcheck passed with missing config!" >&2
  exit 1
fi
echo "==> rsnapshot smoke test PASSED."
