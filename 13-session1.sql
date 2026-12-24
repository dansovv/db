DROP TABLE IF EXISTS accounts;

BEGIN;

CREATE TABLE accounts (
    id INT PRIMARY KEY,
    owner_name VARCHAR(255),
    balance DECIMAL(12, 2) NOT NULL CHECK (balance >= 0)
);

INSERT INTO accounts (id, owner_name, balance) VALUES
(1, 'Иван', 1000.00),
(2, 'Мария', 2500.00);

COMMIT;


BEGIN ISOLATION LEVEL READ COMMITTED;
SELECT * FROM accounts WHERE id = 1 FOR UPDATE;
UPDATE accounts SET balance = 1100.00 WHERE id = 1;
COMMIT;


UPDATE accounts
SET balance = CASE id WHEN 1 THEN 1000.00 WHEN 2 THEN 2500.00 END
WHERE id IN (1, 2);

SELECT * FROM accounts ORDER BY id;

BEGIN ISOLATION LEVEL READ COMMITTED;
UPDATE accounts SET balance = balance - 500 WHERE id = 1;
UPDATE accounts SET balance = balance + 500 WHERE id = 2;

ROLLBACK;
COMMIT;

SELECT * FROM accounts ORDER BY id;