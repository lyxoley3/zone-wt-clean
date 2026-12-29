#!/usr/bin/env sh
set -eu
rc=0
while IFS= read -r wt; do
  [ -z "$wt" ] && continue
  if ! git worktree remove --force "$wt" 2>&1 >&2; then
    printf 'failed to remove worktree: %s\n' "$wt" >&2
    rc=2
  fi
done
exit "$rc"