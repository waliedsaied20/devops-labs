#!/bin/bash
set -euo pipefail

THRESHOLD=${1:-80}
LOG=/tmp/health.log
RED='\e[31m'; GREEN='\e[32m'; NC='\e[0m'
STATUS=0

# Validate threshold is a number
if ! [[ "$THRESHOLD" =~ ^[0-9]+$ ]]; then
  echo "usage: $0 [threshold]   e.g. $0 70"
  exit 1
fi

# Collect CPU, RAM, Disk usage
cpu=$(vmstat 1 2 | tail -1 | awk '{print 100 - $15}')
mem=$(free | awk '/Mem:/ {printf "%d", $3 / $2 * 100}')
disk=$(df / | awk 'NR==2 {gsub("%", ""); print $5}')

check() {
  local name=$1 value=$2
  if (( value > THRESHOLD )); then
    echo -e "${RED}WARNING${NC} $name: ${value}%"
    STATUS=1
  else
    echo -e "${GREEN}OK${NC}      $name: ${value}%"
  fi
  echo "$(date '+%F %T') $name=${value}%" >> "$LOG"
}

check CPU  "$cpu"
check RAM  "$mem"
check Disk "$disk"

exit $STATUS
