#!/bin/bash
# Prints READY, NOT_INSTALLED or NOT_LOGGED_IN.
command -v codex >/dev/null 2>&1 || { echo NOT_INSTALLED; exit 0; }
if codex login status 2>&1 | grep -q "^Logged in"; then echo READY; else echo NOT_LOGGED_IN; fi
