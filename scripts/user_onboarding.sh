#!/bin/bash
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
  echo "ERROR: run this script with sudo"
  exit 1
fi

users_file=${1:-tests/sample-data/users.csv}

if [ ! -f "$users_file" ]; then
  echo "ERROR: file not found: $users_file"
  exit 1
fi

tail -n +2 "$users_file" | while IFS=',' read -r username full_name team shell sudo_access; do

  if [ -z "$username" ]; then
    continue
  fi

  if id "$username" &>/dev/null; then
    echo "SKIP: $username already exists"
    continue
  fi

  if ! getent group "$team" &>/dev/null; then
    groupadd "$team"
    echo "GROUP CREATED: $team"
  fi

  useradd -m -c "$full_name" -s "$shell" -G "$team" "$username"
  echo "CREATED: $username ($full_name) in team $team"

  if [ "$sudo_access" = "yes" ]; then
    usermod -aG sudo "$username"
    echo "SUDO GIVEN: $username"
  fi

done
