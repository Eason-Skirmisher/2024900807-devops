#!/usr/bin/env bash
# load.sh: create the tables of the shop, then load the CSV files.
# Safe to run again: schema.sql starts from zero.
set -euo pipefail

data_dir="${1:-data}"

run_sql() {
    docker compose exec -T shopdb psql -U shop -d shop -q -v ON_ERROR_STOP=1 "$@"
}

database_ready() {
    docker compose exec -T shopdb pg_isready -U shop -d shop >/dev/null 2>&1
}

until database_ready; do
    echo "Waiting for the database..."
    sleep 2
done

run_sql < schema.sql
for table in products customers orders; do
    copy_command="\copy $table FROM pstdin WITH (FORMAT csv, HEADER true)"
    run_sql -c "$copy_command" < "$data_dir/$table.csv"
    echo "[ OK ] $table loaded"
done

run_sql -At -c "SELECT 'orders: ' || count(*) FROM orders;"