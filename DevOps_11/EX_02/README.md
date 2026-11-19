Q1:
Because a container is like a small machine: in the api container, "localhost" is the api itself, not the database.
The database is in another container, and in the compose network it has the name "db", so the API asks "db:5432".

Q2:
It also deletes the volumes of the project, so the database and every order in it are gone.
I would use it only to start from zero, for example to drop test data, never on a real shop.