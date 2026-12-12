#!/bin/bash
echo "Server health check"
date

usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$usage" -gt 80 ]; then 
   echo "Warning: disk is ${usage}% full"
else
   echo "OK: disk is ${usage}% full"
fi 
