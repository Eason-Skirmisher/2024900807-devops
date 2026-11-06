#!/usr/bin/env bash
set -euo pipefail

while true; do
    if curl -fs -m 3 -o /dev/null http://localhost:8000/health; then
        echo "$(date +%T) UP"
    else
        echo "$(date +%T) DOWN"
    fi
    sleep 10
done
