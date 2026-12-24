#!/usr/bin/env bash
# Stop hook. When the wrap is stale, asks Claude once to wrap before it stops.
in=$(cat); printf '%s' "$in" | grep -qE '"stop_hook_active" *: *true' && exit 0
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
out=$(scripts/wrap-check 2>&1) && exit 0
echo "$out"$'\n'"Run the wrap skill, then stop." >&2; exit 2
