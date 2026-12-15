#!/bin/bash
# Starts `codex login --device-auth` in the background; prints the URL and one-time code.
set -u
D="${TMPDIR:-/tmp}/codex-login"
# Starting a new device flow discards the existing login, so never do it while signed in.
if codex login status 2>&1 | grep -q "^Logged in"; then echo "Zaten giris yapilmis (READY)."; exit 0; fi
pkill -f "codex login --device-auth" 2>/dev/null || true
rm -rf "$D" && mkdir -p "$D"
nohup codex login --device-auth > "$D/out" 2>&1 &
for _ in $(seq 1 30); do
  grep -qE "[A-Z0-9]{4}-[A-Z0-9]{4,}" "$D/out" 2>/dev/null && break
  sleep 1
done
CLEAN="$(sed 's/\x1b\[[0-9;]*m//g' "$D/out")"
URL="$(grep -oE "https://auth\.openai\.com/[^[:space:]]*" <<<"$CLEAN" | head -1)"
CODE="$(grep -oE "\b[A-Z0-9]{4}-[A-Z0-9]{4,}\b" <<<"$CLEAN" | head -1)"
if [ -n "$URL" ] && [ -n "$CODE" ]; then
  echo "URL:  $URL"
  echo "KOD:  $CODE"
else
  echo "Giris bilgisi alinamadi:"; echo "$CLEAN"; exit 1
fi
