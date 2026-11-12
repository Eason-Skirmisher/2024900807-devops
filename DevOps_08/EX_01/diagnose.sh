#!/usr/bin/env bash
# diagnose.sh: check the shop API server
set -euo pipefail

SERVICE="${SERVICE:-shop-api}"
PORT="${PORT:-8000}"
OK=0; WARN=0; FAIL=0

ok()   { echo "[ OK ] $1"; OK=$((OK + 1)); }
warn() { echo "[WARN] $1"; WARN=$((WARN + 1)); }
fail() { echo "[FAIL] $1"; FAIL=$((FAIL + 1)); }

check_service() {
    if systemctl is-active --quiet "$SERVICE"; then
        ok "service $SERVICE is active"
    else
        fail "service $SERVICE is not active"
    fi
}

check_port() {
    if [ -n "$(ss -tlnH "sport = :$PORT")" ]; then
        ok "port $PORT is listening"
    else
        fail "port $PORT is not listening"
    fi
}

check_service
check_port
echo "Summary: $OK OK, $WARN WARN, $FAIL FAIL"
[ $((WARN + FAIL)) -eq 0 ] || exit 1