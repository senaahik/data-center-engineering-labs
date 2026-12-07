#!/usr/bin/env bash
set -euo pipefail

database="${1:?Usage: bash generate_report.sh DATABASE QUERIES_SQL}"
queries="${2:?Usage: bash generate_report.sh DATABASE QUERIES_SQL}"

if [[ ! -f "$database" || ! -r "$queries" ]]; then
    printf 'Error: database or SQL file is missing or inaccessible.\n' >&2
    exit 1
fi

results=$(sqlite3 -readonly -bail -header -column "$database" < "$queries")

printf 'Incident Trend Report\n'
printf 'Generated (UTC): %s\n\n' "$(date -u '+%Y-%m-%d %H:%M:%S')"
printf '%s\n' "$results"
