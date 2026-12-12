#!/bin/bash
echo "Server health check"
date

usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$usage" -gt 80 ]; then 
   echo "Warning: disk is ${usage}% full"
else
   echo "OK: disk is ${usage}% full"
fi 

mem=$(free | awk '/Mem:/ {printf "%d", $3/$2*100}')
if [ "$mem" -gt 80 ]; then
   echo "Warning: memory is ${mem}% used"
else
   echo "OK: memory is ${mem}% used"
fi

cpu=$(top -bn1 | awk '/Cpu\(s\)/ {printf "%d", 100-$8}')

if [ "$cpu" -gt 80 ]; then
  echo "WARNING: CPU is ${cpu}% used"
else
  echo "OK: CPU is ${cpu}% used"
fi
