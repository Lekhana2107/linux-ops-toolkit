#!/bin/bash
set -euo pipefail

log_dir=${1:-tests/old-logs}
compress_days=7
delete_days=30
mode=${2:-real}

if [ ! -d "$log_dir" ]; then
  echo "ERROR: folder not found: $log_dir"
  exit 1
fi

echo "Cleaning logs in: $log_dir"

if [ "$mode" = "dry-run" ]; then
  echo "DRY RUN - would compress:"
  find "$log_dir" -name "*.log" -mtime +$compress_days
  echo "DRY RUN - would delete:"
  find "$log_dir" -name "*.gz" -mtime +$delete_days
else
  find "$log_dir" -name "*.log" -mtime +$compress_days -exec gzip {} \;
  find "$log_dir" -name "*.gz" -mtime +$delete_days -delete
  echo "Done: compressed logs older than $compress_days days, deleted older than $delete_days days"
fi
