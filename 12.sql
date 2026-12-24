DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;


DROP TABLE IF EXISTS order_history CASCADE;
DROP TABLE IF EXISTS products CASCADE;


BEGIN;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0) -- Количество на складе
);

CREATE TABLE order_history (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products (product_id),
    quantity_changed INT NOT NULL,
    notes VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (product_id, name, quantity) VALUES
(1, 'Ноутбук', 20),
(2, 'Смартфон', 50);
COMMIT;

-- Задание 1
BEGIN;

UPDATE products
SET quantity = quantity - 5
WHERE name = 'Ноутбук';

INSERT INTO order_history(product_id, quantity_changed, created_at) VALUES
((SELECT product_id FROM products WHERE name = 'Ноутбук'), -5, CURRENT_TIMESTAMP);

COMMIT;

-- Задание 2
BEGIN;

INSERT INTO order_history (product_id, quantity_changed) VALUES (2, -100);

UPDATE products SET quantity = quantity - 100 WHERE product_id = 2;

ROLLBACK;

SELECT quantity
FROM products
WHERE product_id = 2;

SELECT *
FROM order_history;

-- Задание 3
BEGIN;

UPDATE products
SET quantity = quantity - 2
WHERE name = 'Ноутбук';

ROLLBACK;

SELECT quantity
FROM products
WHERE product_id = 1;