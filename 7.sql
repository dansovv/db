SELECT * FROM readers;

SELECT
    book_name AS "Название",
    publish_year AS "Год издания"
FROM books;

SELECT
    book_name AS "Название",
    publish_year AS "Год издания"
FROM books
WHERE publish_year >= 1800 and publish_year <= 1899;

SELECT
    book_name AS "Название",
    publish_year AS "Год издания"
FROM books
WHERE publish_year BETWEEN 1917 and 1991;

SELECT *
FROM readers
WHERE phone_number = '+7-900-222-33-44';

SELECT *
FROM readers
WHERE full_name LIKE '%ов%'

SELECT *
from loan
WHERE actual_return_date IS NULL;

SELECT
    book_name AS "Название",
    publish_year AS "Год издания"
FROM books
ORDER BY book_name;

SELECT *
FROM loan
WHERE actual_return_date is NULL
ORDER BY plan_return_date;

-- 3 Самые новые книги
SELECT *
FROM books
ORDER BY publish_year DESC
LIMIT 3;