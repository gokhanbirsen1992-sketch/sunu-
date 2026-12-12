#!/bin/bash
# Starts `agy login --no-browser` in the background, waiting on a FIFO for the code.
# Prints the sign-in URL. Finish with login_code.sh.
set -u
AGY="$HOME/.local/bin/agy"
D="${TMPDIR:-/tmp}/agy-login"
pkill -f "agy login --no-browser" 2>/dev/null || true
pkill -f "sleep 3600 > '$D/in'" 2>/dev/null || true
rm -rf "$D" && mkdir -p "$D" && mkfifo "$D/in"
# Keep the FIFO's write end open so agy doesn't see EOF before the code arrives.
nohup bash -c "sleep 3600 > '$D/in'" >/dev/null 2>&1 &
nohup "$AGY" login --no-browser < "$D/in" > "$D/out" 2>&1 &
for _ in $(seq 1 30); do
  grep -q "accounts.google.com" "$D/out" 2>/dev/null && break
  sleep 1
done
grep -o "https://accounts.google.com[^[:space:]]*" "$D/out" || { echo "URL alinamadi:"; cat "$D/out"; exit 1; }
