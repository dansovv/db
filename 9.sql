-- Задание 1
SELECT
    category,
    COUNT(product_id) AS product_count
FROM Products
GROUP BY category;

-- Задание 2
SELECT
    SUM(oi.quantity * oi.price_per_unit) AS total_revenue
FROM order_items oi;

-- Задание 3
SELECT
    c.full_name,
    COUNT(o.order_id) AS order_count
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.full_name;

-- Задание 4
SELECT AVG(order_cost)
FROM (
SELECT
    SUM(oi.quantity * oi.price_per_unit) AS order_cost
FROM order_items oi
GROUP BY oi.order_id
);

-- Задание 5
SELECT o.status, COUNT(o.order_id)
FROM orders o
GROUP BY o.status;

-- Задание 6
SELECT p.category
FROM products p
GROUP BY p.category
HAVING COUNT(p.product_id) > 1;

-- Задание 7
SELECT c.full_name
FROM (
    SELECT o.customer_id
    FROM orders o
    RIGHT JOIN customers c ON o.customer_id = c.customer_id
    GROUP BY o.customer_id
    HAVING COUNT(o.order_id) > 1
) cid
JOIN customers c ON c.customer_id = cid.customer_id;

-- Задание 8
SELECT p.product_name
FROM (
    SELECT oi.product_id, SUM(oi.quantity) AS skolko_kupili
    FROM order_items oi
    GROUP BY oi.product_id
) b
JOIN products p ON p.product_id = b.product_id
WHERE b.skolko_kupili IN (
    SELECT MAX(skolko_kupili) AS maksimum
    FROM (
        SELECT oi.product_id, SUM(oi.quantity) AS skolko_kupili
        FROM order_items oi
        GROUP BY oi.product_id
    )
);