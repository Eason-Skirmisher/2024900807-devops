Q1:
"metabase-db" is the database of Metabase itself: its admin account, the saved questions and the dashboards.
"shopdb" is my data: the products, the customers and the orders. Metabase only reads it.
If metabase-db is lost, the dashboards are gone but the data is still in shopdb.

Q2:
Because a container is like a small machine: "localhost" in the metabase container is metabase itself.
The database is in another container, and on the compose network its name is "shopdb", so we use "shopdb".
With "localhost", Metabase would try to connect to its own port 5432 and get a connection refused.

Note:
During the wizard I also enabled the Metabase Sample Database, so an unfiltered query on report_card
also lists its example cards. proof.txt only shows my own two questions and my dashboard.