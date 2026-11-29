#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -gt 0 ]; then
  case "$1" in
    rsnapshot|/usr/bin/rsnapshot)
      exec "$@"
      ;;
    -v|--version|configtest|alpha|beta|gamma|sync)
      exec /usr/bin/rsnapshot "$@"
      ;;
    *)
      exec "$@"
      ;;
  esac
fi

STATE_FILE="/tmp/rsnapshot.state"
PID_FILE="/tmp/rsnapshot.pid"
ACTIVE_CONF="/tmp/rsnapshot.conf"
INTERVAL="${RSNAPSHOT_INTERVAL:-3600}"
LEVEL="${RSNAPSHOT_LEVEL:-alpha}"

if ! [[ "${INTERVAL}" =~ ^[0-9]+$ ]] || [ "${INTERVAL}" -lt 10 ]; then
  echo "ERROR: RSNAPSHOT_INTERVAL must be an integer >= 10 seconds." >&2
  exit 1
fi

SNAP_ROOT="/snapshots"
if [ ! -w "${SNAP_ROOT}" ]; then
  if awk -v d="${SNAP_ROOT}" '$2 == d {f=1} END {exit !f}' /proc/mounts 2>/dev/null && [ "${ALLOW_EPHEMERAL_FALLBACK:-false}" != "true" ]; then
    echo "ERROR: Mounted volume ${SNAP_ROOT} is not writable by UID $(id -u):GID $(id -g)." >&2
    echo "Fix: run 'chown -R $(id -u):$(id -g) <host_snapshots_dir>' or use Docker named volumes (or set ALLOW_EPHEMERAL_FALLBACK=true)." >&2
    exit 1
  fi
  echo "WARN: ${SNAP_ROOT} is not writable by uid $(id -u):$(id -g); using ephemeral /tmp/snapshots." >&2
  SNAP_ROOT="/tmp/snapshots"
  mkdir -p "${SNAP_ROOT}"
fi

if [ -r /config/rsnapshot.conf ]; then
  cp /config/rsnapshot.conf "${ACTIVE_CONF}"
else
  # rsnapshot strictly requires TAB separators between directives and values.
  printf 'config_version\t1.2\n' > "${ACTIVE_CONF}"
  printf 'snapshot_root\t%s/\n' "${SNAP_ROOT}" >> "${ACTIVE_CONF}"
  printf 'no_create_root\t0\n' >> "${ACTIVE_CONF}"
  printf 'cmd_cp\t/bin/cp\n' >> "${ACTIVE_CONF}"
  printf 'cmd_rm\t/bin/rm\n' >> "${ACTIVE_CONF}"
  printf 'cmd_rsync\t/usr/bin/rsync\n' >> "${ACTIVE_CONF}"
  printf 'cmd_ssh\t/usr/bin/ssh\n' >> "${ACTIVE_CONF}"
  printf 'retain\talpha\t%s\n' "${RETAIN_ALPHA:-6}" >> "${ACTIVE_CONF}"
  printf 'retain\tbeta\t%s\n' "${RETAIN_BETA:-7}" >> "${ACTIVE_CONF}"
  printf 'retain\tgamma\t%s\n' "${RETAIN_GAMMA:-4}" >> "${ACTIVE_CONF}"
  printf 'verbose\t2\n' >> "${ACTIVE_CONF}"
  printf 'loglevel\t3\n' >> "${ACTIVE_CONF}"
  printf 'lockfile\t/tmp/rsnapshot.lock\n' >> "${ACTIVE_CONF}"
  printf 'backup\t/source/\tlocalhost/\n' >> "${ACTIVE_CONF}"
fi

/usr/bin/rsnapshot -c "${ACTIVE_CONF}" configtest

printf '%s\n' "$$" > "${PID_FILE}"
stop_requested=0
trap 'stop_requested=1' TERM INT

run_snapshot() {
  if /usr/bin/rsnapshot -c "${ACTIVE_CONF}" "${LEVEL}"; then
    printf 'status=OK\ntimestamp=%s\ninterval=%s\n' "$(date -u +%s)" "${INTERVAL}" > "${STATE_FILE}.tmp"
    mv -f "${STATE_FILE}.tmp" "${STATE_FILE}"
    return 0
  fi
  printf 'status=FAIL\ntimestamp=%s\ninterval=%s\n' "$(date -u +%s)" "${INTERVAL}" > "${STATE_FILE}.tmp"
  mv -f "${STATE_FILE}.tmp" "${STATE_FILE}"
  return 1
}

while [ "${stop_requested}" -eq 0 ]; do
  run_snapshot || true
  elapsed=0
  while [ "${elapsed}" -lt "${INTERVAL}" ] && [ "${stop_requested}" -eq 0 ]; do
    sleep 1
    elapsed=$((elapsed + 1))
  done
done
