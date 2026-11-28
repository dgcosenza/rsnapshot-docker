#!/usr/bin/env bash
set -euo pipefail

PID_FILE="/tmp/rsnapshot.pid"
STATE_FILE="/tmp/rsnapshot.state"
ACTIVE_CONF="${RSNAPSHOT_CONF_PATH:-/tmp/rsnapshot.conf}"

[ -r "${PID_FILE}" ] || exit 1
PID="$(tr -d '\r\n' < "${PID_FILE}")"
[ -n "${PID}" ] && kill -0 "${PID}" 2>/dev/null || exit 1
[ -r "${ACTIVE_CONF}" ] || exit 1

/usr/bin/rsnapshot -c "${ACTIVE_CONF}" configtest >/dev/null 2>&1 || exit 1

[ -r "${STATE_FILE}" ] || exit 1
grep -q '^status=OK$' "${STATE_FILE}" || exit 1
