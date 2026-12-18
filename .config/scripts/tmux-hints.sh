#!/usr/bin/env bash

CONTENT=$(cat /tmp/tmux-hints-content 2>/dev/null)

if [[ -z "$CONTENT" ]]; then
  tmux display-message -d 3000 "tmux-hints: could not capture pane"
  exit 0
fi

URL_RE='https?://[[:alnum:]_.~:/?#@!$&()*+,;=%-]+'
PATH_RE='/[[:alnum:]_.][[:alnum:]_./:-]*(/[[:alnum:]_.][[:alnum:]_./:-]*)+|\$[A-Z_][A-Z0-9_]*/[[:alnum:]_.][[:alnum:]_./:-]*'
HASH_RE='\b[0-9a-f]{40}\b|\b[0-9a-f]{7,12}\b'
IP_RE='\b([0-9]{1,3}\.){3}[0-9]{1,3}\b'
K8S_RE='\b[a-z][a-z0-9]*(-[a-z0-9]+)*-[a-z0-9]*[0-9][a-z0-9]*(-[a-z0-9]+)*\b|\b[a-z][a-z0-9-]+-[a-z0-9]*[0-9][a-z0-9]{3,9}-[a-z0-9]*[0-9][a-z0-9]{2,4}\b'

urls=$(printf '%s\n'   "$CONTENT" | grep -oE "$URL_RE"  | sed 's/^/[URL]  /' || true); urls=${urls:-}
raw_paths=$(printf '%s\n' "$CONTENT" | grep -oE "$PATH_RE" | grep -v '^/[[:space:]]*$' || true)
# filter out paths that are substrings of matched URLs
url_list=$(printf '%s\n' "$urls" | sed 's/^\[URL\]  //')
paths=$(printf '%s\n' "$raw_paths" | awk -v urls="$url_list" '
  BEGIN { n=split(urls, U, "\n"); for (i=1;i<=n;i++) urlmap[U[i]]=1 }
  { skip=0; for (u in urlmap) { if (index(u, $0) > 0) { skip=1; break } } if (!skip) print }
' | sed 's/^/[PATH] /' || true); paths=${paths:-}
hashes=$(printf '%s\n' "$CONTENT" | grep -oE "$HASH_RE" | sed 's/^/[HASH] /' || true); hashes=${hashes:-}
ips=$(printf '%s\n'    "$CONTENT" | grep -oE "$IP_RE"   | sed 's/^/[IP]   /' || true); ips=${ips:-}
k8s=$(printf '%s\n'    "$CONTENT" | grep -oE "$K8S_RE"  | sed 's/^/[K8S]  /' || true); k8s=${k8s:-}

DEDUPED=$(printf '%s\n' "$urls" "$paths" "$hashes" "$ips" "$k8s" \
  | grep -v '^[[:space:]]*$' \
  | awk '{ val = substr($0, index($0, $2)); if (!seen[val]++) print }')
DEDUPED=${DEDUPED:-}

if [[ -z "$DEDUPED" ]]; then
  tmux display-message -d 3000 "tmux-hints: no matches found"
  exit 0
fi

printf '%s\n' "$DEDUPED" | fzf \
  --prompt="hint > " \
  --header="<enter> act  <esc> cancel" \
  --no-sort \
  --layout=reverse \
  --color=bg:-1,bg+:-1,gutter:-1 > /tmp/tmux-hints-selected || true

SELECTED=$(cat /tmp/tmux-hints-selected)
SELECTED=${SELECTED%$'\n'}
SELECTED=${SELECTED%$'\r'}

[[ -z "$SELECTED" ]] && exit 0

TAG=$(printf '%s' "$SELECTED" | awk '{print $1}')
VALUE=$(printf '%s' "$SELECTED" | awk '{$1=""; sub(/^ +/, ""); sub(/[[:space:]]+$/, ""); print}')
VALUE=${VALUE%$'\n'}

if [[ "$TAG" == "[URL]" ]]; then
  # strip trailing prose punctuation characters one at a time
  VALUE=$(printf '%s' "$VALUE" | sed 's/[.,;:"'"'"')]*$//')
  open "$VALUE"
elif [[ "$TAG" == "[PATH]" ]]; then
  EXPANDED=$(printf '%s' "$VALUE" | envsubst)
  tmux new-window nvim "$EXPANDED"
elif [[ "$TAG" == "[HASH]" || "$TAG" == "[IP]" || "$TAG" == "[K8S]" ]]; then
  printf '%s' "$VALUE" | pbcopy
  tmux display-message -d 3000 "Copied: $VALUE"
else
  tmux display-message -d 3000 "tmux-hints: unknown tag $TAG"
fi
