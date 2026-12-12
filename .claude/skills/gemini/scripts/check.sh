#!/bin/bash
# Prints READY, NOT_INSTALLED or NOT_LOGGED_IN.
AGY="$HOME/.local/bin/agy"
if [ ! -x "$AGY" ]; then echo NOT_INSTALLED; exit 0; fi
if "$AGY" login --status >/dev/null 2>&1; then echo READY; else echo NOT_LOGGED_IN; fi
