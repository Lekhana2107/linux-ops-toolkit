#!/bin/bash
echo "Server health check"
date

log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') $1" | tee -a logs/health.log
}

usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$usage" -gt 80 ]; then 
   log "Warning: disk is ${usage}% full"
else
   log "OK: disk is ${usage}% full"
fi 

mem=$(free | awk '/Mem:/ {printf "%d", $3/$2*100}')
if [ "$mem" -gt 80 ]; then
   log "Warning: memory is ${mem}% used"
else
   log "OK: memory is ${mem}% used"
fi

cpu=$(vmstat 1 2 | tail -1 | awk '{print 100-$15}')

if [ "$cpu" -gt 80 ]; then
  log "WARNING: CPU is ${cpu}% used"
else
  log "OK: CPU is ${cpu}% used"
fi

