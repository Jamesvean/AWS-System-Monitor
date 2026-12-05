#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C

printf 'Host: %s\n' "$(hostname)"
printf 'UTC time: %s\n' "$(date -u '+%Y-%m-%d %H:%M:%S UTC')"
printf '\nCPU and load\n'
printf 'Logical CPUs: %s\n' "$(nproc)"
uptime
printf '\nMemory\n'
free -h
printf '\nRoot filesystem\n'
df -h /
printf '\nTop five processes by CPU usage\n'
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | sed -n '1,6p'
