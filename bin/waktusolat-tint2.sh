#!/usr/bin/env bash
set -euo pipefail

exec ~/.xmonad/bin/waktusolat-display-raw.sh \
  | sed -u -E '
      s/&/\&amp;/g;
      s/<fc=([^,>]+),([^>]+)>/<span foreground="\1" background="\2">/g;
      s/<fc=([^>]+)>/<span foreground="\1" background="#000000">/g;
      s/<\/fc>/<\/span>/g
    '
