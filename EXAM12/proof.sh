#!/usr/bin/env bash
# proof.sh (given): prints the proofs of your exam. Do not change it.
# Use it at the end:   ./proof.sh > proof.txt 2>&1
set -uo pipefail

metabase_sql() {
  docker compose exec -T metabase-db psql -U metabase -d metabase -At -c "$1"
}

echo "== who and when =="
whoami
hostname
date

echo "== load.sh, first run =="
./load.sh
echo "exit code: $?"

echo "== load.sh, second run =="
./load.sh
echo "exit code: $?"

echo "== services =="
docker compose ps

echo "== Metabase: databases =="
metabase_sql "SELECT name || ' on host ' || (details::json ->> 'host') FROM metabase_database WHERE engine = 'postgres';"

echo "== Metabase: saved questions =="
metabase_sql "SELECT c.name || ' (' || c.display || ')' FROM report_card c JOIN metabase_database b ON b.id = c.database_id WHERE NOT c.archived AND b.engine = 'postgres' ORDER BY c.name;"

echo "== Metabase: dashboards =="
metabase_sql "SELECT d.name || ': ' || count(dc.card_id) || ' questions' FROM report_dashboard d LEFT JOIN report_dashboardcard dc ON dc.dashboard_id = d.id WHERE NOT d.archived AND NOT EXISTS (SELECT 1 FROM report_dashboardcard x JOIN report_card c ON c.id = x.card_id JOIN metabase_database b ON b.id = c.database_id WHERE x.dashboard_id = d.id AND b.engine <> 'postgres') GROUP BY d.id, d.name ORDER BY d.name;"
