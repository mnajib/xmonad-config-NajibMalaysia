#!/usr/bin/env bash
# get-movie-mode-status.sh
# Runs under xmobar (CommandReader). Exits when xmobar goes away.

FILE="/tmp/${USER}-movie-mode-status"
parent=$PPID

while kill -0 "$parent" 2>/dev/null; do
  [ -f "$FILE" ] && cat "$FILE" || true
  sleep 3
done
