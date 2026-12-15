#!/bin/bash
# Usage: ask.sh [-m MODEL] [-t SECONDS] [-d DIR] [-i IMAGE] "prompt"   (or prompt on stdin)
# Prints only the final answer on stdout; the full Codex transcript goes to stderr.
set -u
TIMEOUT=300
ARGS=()
while getopts "m:t:d:i:" o; do
  case $o in
    m) ARGS+=(-m "$OPTARG") ;;
    t) TIMEOUT="$OPTARG" ;;
    d) ARGS+=(--add-dir "$(realpath "$OPTARG")") ;;
    i) ARGS+=(-i "$(realpath "$OPTARG")") ;;
    *) echo "Usage: ask.sh [-m MODEL] [-t SECONDS] [-d DIR] [-i IMAGE] \"prompt\"" >&2; exit 2 ;;
  esac
done
shift $((OPTIND - 1))
if [ $# -gt 0 ]; then PROMPT="$*"; else PROMPT="$(cat)"; fi
[ -n "$PROMPT" ] || { echo "Bos istem" >&2; exit 2; }
codex login status 2>&1 | grep -q "^Logged in" || { echo "NOT_LOGGED_IN: once login_start.sh" >&2; exit 3; }
# Empty scratch dir + read-only sandbox: Codex cannot touch the repo unless -d is given.
WORK="$(mktemp -d)"
OUT="$WORK/.answer.txt"
cd "$WORK" || exit 1
timeout "$TIMEOUT" codex exec --skip-git-repo-check --ephemeral -s read-only \
  -o "$OUT" "${ARGS[@]}" -- "$PROMPT" < /dev/null >&2
rc=$?
[ -s "$OUT" ] && { cat "$OUT"; echo; }
cd / && rm -rf "$WORK"
exit $rc
