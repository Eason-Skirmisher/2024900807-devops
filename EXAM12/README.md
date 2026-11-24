Q1: To start the project from zero, I run these commands in order:
cd ~/course && git pull
cp -r ~/course/EXAM/exam-group-1-2 ~/devops/EXAM12
cd ~/devops/EXAM12
cp .env.example .env
nano .env   (I write the two real passwords)
docker compose up -d
./load.sh
Then I open "http://192.168.245.128:3000" in the browser and I connect the database "Tea".

Q2: There are two databases because Metabase needs its own database to keep its settings.
"teadb" keeps the shop data: "teas", "clients" and "sales".
"metabase-db" keeps the Metabase data: the account, the questions and the dashboard.

Q3: If "data/sales.csv" is missing and I run "./load.sh", the out put is:

[ OK ] teas loaded
[ OK ] clients loaded
./load.sh: 行 24: data/sales.csv: 没有那个文件或目录
exit code is 1

$ docker compose exec -T teadb psql -U tea -d tea -Atc "select (select count(*) from teas), (select count(*) from clients), (select count(*) from sales);"
10|50|0

Then "teas" has 10 lines, "clients" has 50 lines and "sales" has 0 line.
Why: "schema.sql" drops the 3 tables first, then the script loads "teas" and "clients", and it stops on "sales" because the file does not exist.

Q4: After "docker compose down" and "docker compose up -d", the sales and the dashboard are still there, because the data is in the volumes "teadata" and "metabasedata", and "down" does not delete the volumes.
After "docker compose down -v" the volumes are deleted, so the 3 tables are empty and the dashboard is gone, and I must run "./load.sh" and Metabase again.