#!/usr/bin/env bash
# diagnose.sh: check the shop API server
set -euo pipefail

SERVICE="${SERVICE:-shop-api}"
PORT="${PORT:-8000}"
DISK_WARN="${DISK_WARN:-85}"
DISK_FAIL="${DISK_FAIL:-95}"
ERR_WARN="${ERR_WARN:-10}"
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

check_http() {
    if curl -fs -m 3 -o /dev/null "http://localhost:$PORT/health"; then
        ok "http://localhost:$PORT/health answers"
    else
        fail "http://localhost:$PORT/health does not answer"
    fi
}

check_disk() {
    local used
    used=$(df --output=pcent / | tail -n 1 | tr -dc '0-9')
    if [ "$used" -ge "$DISK_FAIL" ]; then
        fail "disk / is $used% full (fail at $DISK_FAIL%)"
    elif [ "$used" -ge "$DISK_WARN" ]; then
        warn "disk / is $used% full (warn at $DISK_WARN%)"
    else
        ok "disk / is $used% full"
    fi
}

check_errors() {
    local n
    n=$(journalctl -p err --since "1 hour ago" -q --no-pager | wc -l)
    if [ "$n" -gt "$ERR_WARN" ]; then
        warn "errors: $n in the last hour"
    else
        ok "errors: $n in the last hour"
    fi
}

check_load() {
    local load cores
    load=$(cut -d' ' -f1 /proc/loadavg)
    cores=$(nproc)
    if awk -v l="$load" -v c="$cores" 'BEGIN { exit !(l > c) }'; then
        warn "load $load is higher than $cores cores"
    else
        ok "load $load (cores: $cores)"
    fi
}

check_load
check_service
check_port
check_http
check_disk
check_errors
echo "Summary: $OK OK, $WARN WARN, $FAIL FAIL"
[ $((WARN + FAIL)) -eq 0 ] || exit 1
