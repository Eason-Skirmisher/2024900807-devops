#!/usr/bin/env bash
# load.sh: create the tables of the tea shop, then load the CSV files.
# Safe to run again: schema.sql starts from zero.
set -euo pipefail

data_dir="${1:-data}"

run_sql() {
    docker compose exec -T teadb psql -U tea -d tea -q -v ON_ERROR_STOP=1 "$@"
}

database_ready() {
    docker compose exec -T teadb pg_isready -U tea -d tea >/dev/null 2>&1
}

until database_ready; do
    echo "Waiting for the database..."
    sleep 2
done

run_sql < schema.sql
for table in teas clients sales; do
    copy_command="\copy $table FROM pstdin WITH (FORMAT csv, HEADER true)"
    run_sql -c "$copy_command" < "$data_dir/$table.csv"
    echo "[ OK ] $table loaded"
done

for table in teas clients sales; do
    run_sql -At -c "SELECT '$table: ' || count(*) FROM $table;"
done
