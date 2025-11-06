#!/usr/bin/env bash
set -Eeuo pipefail

STATE_FILE=${STATE_FILE:-/tmp/graceful.state}
INTERVAL=${INTERVAL:-5}

cleanup() {
  if [[ -f "$STATE_FILE" ]]; then
    rm -f "$STATE_FILE"
    echo "Cleaning up… removed $STATE_FILE"
  else
    echo "Cleaning up… nothing to remove"
  fi
}

trap cleanup SIGINT

echo "Heartbeat running. Writing timestamp to $STATE_FILE every ${INTERVAL}s. Press Ctrl-C to stop."
while true; do
  date -u +"%Y-%m-%dT%H:%M:%SZ" >"$STATE_FILE"
  echo "heartbeat → $(cat "$STATE_FILE")"
  sleep "$INTERVAL"
done
