-- schema.sql: the tables of the tea shop. Safe to run again: it starts from zero.
SET client_min_messages = warning;
DROP TABLE IF EXISTS sales, clients, teas;

CREATE TABLE teas (
    id     integer PRIMARY KEY,
    name   text NOT NULL,
    origin text NOT NULL,
    price  numeric(6,2) NOT NULL
);

CREATE TABLE clients (
    id        integer PRIMARY KEY,
    name      text NOT NULL,
    city      text NOT NULL,
    joined_on date NOT NULL
);

CREATE TABLE sales (
    id        integer PRIMARY KEY,
    client_id integer NOT NULL REFERENCES clients(id),
    tea_id    integer NOT NULL REFERENCES teas(id),
    quantity  integer NOT NULL,
    sold_on   date NOT NULL
);
