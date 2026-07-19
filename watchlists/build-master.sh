#!/usr/bin/env bash
# Rebuild _all-iocs.csv as the union of every per-threat watchlist in this folder.
# Run after adding or editing any individual <threat>.csv file.
#   usage: ./build-master.sh
set -euo pipefail
cd "$(dirname "$0")"

master="_all-iocs.csv"
first=1
: > "$master.tmp"
for f in *.csv; do
  [ "$f" = "$master" ] && continue
  if [ $first -eq 1 ]; then
    head -1 "$f" >> "$master.tmp"   # shared header, once
    first=0
  fi
  tail -n +2 "$f" >> "$master.tmp"
done
mv "$master.tmp" "$master"
echo "Rebuilt $master: $(($(wc -l < "$master") - 1)) indicators from $(ls *.csv | grep -vc "^$master$") source list(s)."
