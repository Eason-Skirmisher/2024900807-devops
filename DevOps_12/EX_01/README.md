Q1:
Because "schema.sql" starts with "DROP TABLE IF EXISTS orders, customers, products;".
So the second run deletes the tables and creates them again, then loads the same 1205 rows.
It is not an append: the rows already there are removed first.

Q2:
The script stops with exit code 1.
The line "run_sql -c "$copy_command" < "$data_dir/$table.csv"" fails, because bash cannot open the missing file,
and "set -e" stops the script at that first error.