#!/bin/bash
set -euo pipefail

log_file=${1:-tests/sample-data/access.log}

if [ ! -f "$log_file" ]; then
  echo "ERROR: file not found: $log_file"
  exit 1
fi

echo "Log report for: $log_file"
echo "Total requests: $(wc -l < "$log_file")"

echo ""
echo "Top 3 IP addresses:"
awk '{print $1}' "$log_file" | sort | uniq -c | sort -rn | head -3

echo ""
echo "Status codes:"
awk '{print $9}' "$log_file" | sort | uniq -c | sort -rn

echo ""
echo "Top 3 pages:"
awk '{print $7}' "$log_file" | sort | uniq -c | sort -rn | head -3
