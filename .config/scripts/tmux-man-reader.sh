#!/usr/bin/env bash

choice=$(manpath 2>/dev/null | tr ':' '\n' | while IFS= read -r p; do
  [[ -d "$p" ]] && find -L "$p" -mindepth 2 -maxdepth 2 -type f 2>/dev/null
done |
  sed -E 's#.*/([^/]+)\.[0-9]+.*$#\1#' |
  sort -u |
  while IFS= read -r cmd; do command -v "$cmd" &>/dev/null && printf '%s\n' "$cmd"; done |
  fzf --color=bg:-1,bg+:-1,gutter:-1)

[[ -n "$choice" ]] && exec man "$choice"
