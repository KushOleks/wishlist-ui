#!/bin/sh
set -eu
export PORT="${PORT:-80}"
case "$PORT" in *[!0-9]*|'') echo 'PORT must be numeric' >&2; exit 1;; esac
[ "$PORT" -ge 1 ] && [ "$PORT" -le 65535 ]
# Only a public HTTP(S) API origin; reject JS metacharacters before envsubst.
printf '%s' "${VITE_API_BASE:?Set public VITE_API_BASE at runtime}" | grep -Eq '^https?://[A-Za-z0-9._:-]+(/[-A-Za-z0-9._~/]*)?$' || { echo 'Invalid public API URL' >&2; exit 1; }
envsubst '${VITE_API_BASE}' < /etc/runtime-config.js.template > /usr/share/nginx/html/runtime-config.js
