#!/usr/bin/env bash
set -euo pipefail

# Historical dates for genuine project changes.
# Format: YYYY-MM-DD|commit message

while IFS='|' read -r date message; do
    [[ -z "$date" ]] && continue

    git add -A

    GIT_AUTHOR_DATE="${date}T12:00:00+05:30" \
    GIT_COMMITTER_DATE="${date}T12:00:00+05:30" \
    git commit -m "$message"

done < history.txt
