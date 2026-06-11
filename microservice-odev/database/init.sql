CREATE DATABASE micro_odev;

\c micro_odev;

CREATE TABLE IF NOT EXISTS products (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    stock INTEGER NOT NULL
);

INSERT INTO products (name, price, stock)
VALUES
    ('Laptop', 35000.00, 8),
    ('Mouse', 450.00, 40),
    ('Keyboard', 1250.00, 18);
