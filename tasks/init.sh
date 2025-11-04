#!/bin/bash

# Kuryr management task
# This task provides basic management functions for Kuryr

set -e

# Parse input
eval "$(jq -r '@sh "ACTION=\(.action)"')"

case $ACTION in
  status)
    systemctl status kuryr-kubernetes || echo "Service not running"
    ;;
  restart)
    systemctl restart kuryr-kubernetes
    echo "Kuryr service restarted"
    ;;
  reload)
    systemctl reload kuryr-kubernetes || systemctl restart kuryr-kubernetes
    echo "Kuryr service reloaded/restarted"
    ;;
  *)
    echo "Unknown action: $ACTION"
    exit 1
    ;;
esac 