-- schema.sql: the tables of the shop. Safe to run again: it starts from zero.
SET client_min_messages = warning;
DROP TABLE IF EXISTS orders, customers, products;

CREATE TABLE products (
    id       integer PRIMARY KEY,
    name     text NOT NULL,
    category text NOT NULL,
    price    numeric(6,2) NOT NULL
);

CREATE TABLE customers (
    id          integer PRIMARY KEY,
    name        text NOT NULL,
    city        text NOT NULL,
    signup_date date NOT NULL
);

CREATE TABLE orders (
    id          integer PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES customers(id),
    product_id  integer NOT NULL REFERENCES products(id),
    quantity    integer NOT NULL,
    order_date  date NOT NULL
);
