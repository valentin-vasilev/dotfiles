#!/usr/bin/env bash

choice=$(find /usr/share/man/man1 /usr/share/man/man8 -type f |
  sed -E 's#.*/([^/]+)\.[0-9]+.*$#\1#' |
  sort -u |
  while IFS= read -r cmd; do command -v "$cmd" &>/dev/null && printf '%s\n' "$cmd"; done |
  fzf)

[[ -n "$choice" ]] && exec man "$choice"
