#!/usr/bin/env bash
set -euo pipefail

echo "=== Host Environment Report ==="
echo "User:          $(whoami) (EUID:$(id -u))"
echo "Hostname:      $(hostname)"
echo "Kernel:        $(uname -r)"
echo "Date (ISO):    $(date -u +"%Y-%m-%dT%H:%M:%SZ")"

echo ""
echo "--- Disk Usage ---"
df -h /

echo ""
echo "--- Memory Usage ---"
if command -v free >/dev/null 2>&1; then
  free -h
else
  echo "free command not available on this host"
fi

echo ""
echo "--- Docker Daemon Status ---"
if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
  echo "Docker daemon: ACTIVE ($(docker --version))"
else
  echo "Docker daemon: INACTIVE or NOT INSTALLED"
  exit 1
fi
