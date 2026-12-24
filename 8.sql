-- Удаляем таблицы, если они существуют, чтобы избежать ошибок при повторном выполнении
DROP TABLE IF EXISTS Order_Items;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

-- Создание таблицы Покупателей
CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    registration_date DATE NOT NULL,
    recommended_by INT,
    FOREIGN KEY (recommended_by) REFERENCES Customers(customer_id)
);

-- Создание таблицы Товаров
CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

-- Создание таблицы Заказов
CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Создание таблицы Состава Заказа
CREATE TABLE Order_Items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price_per_unit DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Наполнение таблиц данными
INSERT INTO Customers (customer_id, full_name, email, registration_date, recommended_by) VALUES
(1, 'Иван Иванов', 'ivan.ivanov@example.com', '2023-01-15', NULL),
(2, 'Мария Петрова', 'maria.petrova@example.com', '2023-02-20', 1),
(3, 'Алексей Смирнов', 'alex.smirnov@example.com', '2023-03-10', 1),
(4, 'Елена Васильева', 'elena.v@example.com', '2023-04-01', 2),
(5, 'Андрей Николаев', 'andrey.n@example.com', '2023-05-01', NULL);

INSERT INTO Products (product_name, category, price) VALUES
('Смартфон', 'Электроника', 70000.00),
('Ноутбук', 'Электроника', 120000.00),
('Кофемашина', 'Бытовая техника', 25000.00),
('Книга "Основы SQL"', 'Книги', 1500.00),
('Фен', 'Бытовая техника', 4500.00),
('Пылесос', 'Бытовая техника', 15000.00);

INSERT INTO Orders (customer_id, order_date, status) VALUES
(1, '2024-05-10', 'Доставлен'),
(2, '2024-05-12', 'В обработке'),
(1, '2024-05-15', 'Отправлен'),
(3, '2024-05-16', 'Доставлен');

INSERT INTO Order_Items (order_id, product_id, quantity, price_per_unit) VALUES
(1, 1, 1, 70000.00),  -- Иван купил Смартфон
(1, 4, 2, 1400.00),   -- и 2 книги
(2, 2, 1, 120000.00), -- Мария купила Ноутбук
(3, 3, 1, 25000.00),  -- Иван купил Кофемашину
(4, 1, 1, 70000.00),  -- Алексей купил Смартфон
(4, 5, 1, 4500.00);   -- и Фен

-- Задание 1
SELECT c.full_name, o.order_date
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

-- Задание 2
SELECT
    c.full_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- Задание 3
SELECT
    p.product_name,
    oi.quantity,
    oi.price_per_unit
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_id = 1;

-- Задание 4
SELECT full_name
FROM customers 
WHERE customer_id 
IN (SELECT customer_id FROM orders WHERE order_id
IN (SELECT order_id FROM order_items WHERE product_id
IN (SELECT product_id FROM products p WHERE product_name = 'Смартфон')));

-- Задание 5
SELECT *
FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- Задание 6
SELECT o.order_id, o.order_date
FROM orders o
WHERE EXISTS (SELECT price_per_unit FROM order_items oi WHERE o.order_id = oi.order_id AND price_per_unit > 100000);

-- Задание 7
SELECT DISTINCT c.full_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.product_id
WHERE o.order_id IS NULL OR p.product_name != 'Ноутбук';

-- Этот способ не совсем правильный, так как он включает покупателей
-- у которых хотябы в одном заказе нет ноутбука
-- но как сделать по другому с LEFT JOIN я не придумал

-- Вот демонстрация
INSERT INTO Orders (customer_id, order_date, status) VALUES
(1, '2024-05-18', 'В обработке');
INSERT INTO Order_Items (order_id, product_id, quantity, price_per_unit) VALUES
(5, 2, 1, 120000.00); -- Иван Иванов заказал ноутбук
-- но так как у него есть заказы без ноутбука
-- выборка сверху все равно его включит

DELETE FROM order_items WHERE order_id = '5';
DELETE FROM orders WHERE order_date = '2024-05-18';

SELECT c.full_name
FROM customers c
WHERE customer_id
NOT IN (SELECT o.customer_id FROM orders o WHERE order_id
IN (SELECT oi.order_id FROM order_items oi WHERE product_id
IN (SELECT p.product_id FROM products p WHERE p.product_name = 'Ноутбук')));

-- Задание 8
SELECT p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.order_id IS NULL;

SELECT p.product_name
FROM order_items oi
RIGHT JOIN order_items oi ON p.product_id = oi.product_id;

-- Задание 9
SELECT c.full_name, p.product_name, oi.quantity
FROM customers c
FULL OUTER JOIN orders o ON c.customer_id = o.customer_id
FULL OUTER JOIN order_items oi ON o.order_id = oi.order_id
FULL OUTER JOIN products p ON oi.product_id = p.product_id;

-- Задание 10
SELECT c.full_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.product_id
WHERE p.price IN (SELECT MAX(price) FROM products);

-- Задание 11
SELECT c.full_name, p.category
FROM customers c
CROSS JOIN products p;

-- Задание 12
SELECT
    cs.full_name AS new_customer,
    c.full_name AS recommended_by
FROM customers c
JOIN customers cs ON c.customer_id= cs.recommended_by;