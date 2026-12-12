#!/bin/bash
# Usage: ask.sh [-m MODEL] [-t SECONDS] [-d DIR] "prompt"   (or prompt on stdin)
set -u
AGY="$HOME/.local/bin/agy"
MODEL="gemini-4-neon-medium"
TIMEOUT=300
DIRS=()
while getopts "m:t:d:" o; do
  case $o in
    m) MODEL="$OPTARG" ;;
    t) TIMEOUT="$OPTARG" ;;
    d) DIRS+=(--add-dir "$(realpath "$OPTARG")") ;;
    *) echo "Usage: ask.sh [-m MODEL] [-t SECONDS] [-d DIR] \"prompt\"" >&2; exit 2 ;;
  esac
done
shift $((OPTIND - 1))
if [ $# -gt 0 ]; then PROMPT="$*"; else PROMPT="$(cat)"; fi
[ -n "$PROMPT" ] || { echo "Bos istem" >&2; exit 2; }
"$AGY" login --status >/dev/null 2>&1 || { echo "NOT_LOGGED_IN: once login_start.sh" >&2; exit 3; }
# Run from an empty scratch dir so the agent cannot touch the repo unless -d is given.
WORK="$(mktemp -d)"
cd "$WORK" || exit 1
timeout "$((TIMEOUT + 15))" "$AGY" -p "$PROMPT" --model "$MODEL" \
  --print-timeout "${TIMEOUT}s" "${DIRS[@]}"
rc=$?
cd / && rm -rf "$WORK"
exit $rc
