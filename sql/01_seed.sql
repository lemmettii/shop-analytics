DROP SCHEMA IF EXISTS shop CASCADE;
CREATE SCHEMA shop;
SET search_path TO shop;
SELECT setseed(0.42);

CREATE TABLE customers (customer_id int PRIMARY KEY, city text NOT NULL, signup_date date NOT NULL);
CREATE TABLE products (product_id int PRIMARY KEY, name text NOT NULL, category text NOT NULL, price numeric(10,2) NOT NULL);
CREATE TABLE orders (order_id int PRIMARY KEY, customer_id int NOT NULL REFERENCES customers, order_date date NOT NULL, status text NOT NULL);
CREATE TABLE order_items (order_id int REFERENCES orders, product_id int REFERENCES products, qty int NOT NULL, price numeric(10,2) NOT NULL, PRIMARY KEY (order_id, product_id));

INSERT INTO customers
SELECT g, (ARRAY['Алматы','Астана','Москва','Ташкент','Минск'])[1 + floor(random()*5)::int],
       date '2025-01-01' + floor(random()*365)::int
FROM generate_series(1,500) g;

INSERT INTO products
SELECT g, 'Товар ' || g, (ARRAY['Электроника','Дом','Спорт','Книги'])[1 + (g % 4)],
       round((5 + random()*195)::numeric, 2)
FROM generate_series(1,40) g;

INSERT INTO orders
SELECT g, 1 + floor(random()*450)::int, date '2026-01-01' + floor(random()*360)::int,
       CASE WHEN random() < 0.9 THEN 'paid' ELSE 'cancelled' END
FROM generate_series(1,3000) g;

INSERT INTO order_items
SELECT o.order_id, p.product_id, 1 + floor(random()*3)::int, p.price
FROM orders o
JOIN products p ON random() < 0.06; 

