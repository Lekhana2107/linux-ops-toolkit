#!/bin/bash
set -euo pipefail
disk_limit=80
status=0


while getopts "d:" opt; do
  case $opt in
    d) disk_limit=$OPTARG ;;
    *) echo "Usage: $0 [-d disk_limit]"; exit 1 ;;
  esac
done

echo "Server health check"
date

log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') $1" | tee -a logs/health.log
}

usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$usage" -gt "$disk_limit" ]; then 
   log "Warning: disk is ${usage}% full"
   status=1
else
   log "OK: disk is ${usage}% full"
fi 

mem=$(free | awk '/Mem:/ {printf "%d", $3/$2*100}')
if [ "$mem" -gt 80 ]; then
   log "Warning: memory is ${mem}% used"
   status=1
else
   log "OK: memory is ${mem}% used"
fi

cpu=$(vmstat 1 2 | tail -1 | awk '{print 100-$15}')

if [ "$cpu" -gt 80 ]; then
  log "WARNING: CPU is ${cpu}% used"
  status=1
else
  log "OK: CPU is ${cpu}% used"
fi

exit $status 
