#!/bin/sh
set -eu
list="${1:?branch list path required}"
count=0
while IFS= read -r branch; do
  [ -n "$branch" ] && count=$((count + 1))
done < "$list"
printf 'git_prunable_branches_total %d\n' "$count"