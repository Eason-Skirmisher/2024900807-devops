#!/usr/bin/env bash
set -euo pipefail

base="${1:-http://localhost:8000}"
fails=0

# check METHOD PATH EXPECTED [DATA]
check() {
    local method=$1 path=$2 expected=$3 data=${4:-}
    local code
    if [ -n "$data" ]; then
        code=$(curl -s -o /dev/null -w "%{http_code}" -X "$method" \
              -H "Content-Type: application/json" -d "$data" "$base$path") || code=000
    else
        code=$(curl -s -o /dev/null -w "%{http_code}" -X "$method" "$base$path") || code=000
    fi
    if [ "$code" = "$expected" ]; then
        echo "[ OK ] $method $path → $code"
    else
        echo "[FAIL] $method $path → $code (expected $expected)"
        fails=$((fails + 1))
    fi
}

check GET /health 200
check POST /orders 201 '{"product_id": 1, "quantity": 1}'
check GET /products/1 200
check GET /products/99 404

if [ "$fails" -ne 0 ]; then
    exit 1
fi
exit 0