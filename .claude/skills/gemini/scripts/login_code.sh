#!/bin/bash
# Usage: login_code.sh '<authorization code or full callback URL>'
set -u
D="${TMPDIR:-/tmp}/agy-login"
[ -p "$D/in" ] || { echo "Bekleyen giris yok; once login_start.sh"; exit 1; }
printf '%s\n' "$1" > "$D/in"
for _ in $(seq 1 30); do
  grep -qE "Signed in|rror|nvalid|ailed" "$D/out" && break
  sleep 1
done
tail -3 "$D/out"
pkill -f "sleep 3600 > '$D/in'" 2>/dev/null || true
"$HOME/.local/bin/agy" login --status
