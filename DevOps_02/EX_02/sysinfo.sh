#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 LIMIT" >&2
    exit 2
fi
limit="$1"

# 1. the limit must be a number
if ! [[ "$limit" =~ ^[0-9]+$ ]]; then
    echo "Usage: $0 LIMIT (a number)" >&2
    exit 2
fi

# 2. the state of the VM
echo "Host: $(hostname)"
uptime -p
free -h | grep -E 'Mem|内存'

# 3. disk use of / as a number, like 34
used=$(df --output=pcent / | tail -n 1 | tr -dc '0-9')

if [ "$used" -ge "$limit" ]; then
    echo "DISK: $used% (limit $limit%)" >&2
    exit 1
fi
echo "DISK OK: $used%"
exit 0