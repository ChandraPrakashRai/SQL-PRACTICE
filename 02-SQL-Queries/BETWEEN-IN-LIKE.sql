SELECT * FROM students WHERE age BETWEEN 18 AND 25;
SELECT * FROM students WHERE city IN ('Noida','Delhi','Ghaziabad');
-- % matches any sequence; _ matches one character.
SELECT * FROM students WHERE full_name LIKE 'A%';
SELECT * FROM students WHERE full_name ILIKE '%sharma%'; -- PostgreSQL case-insensitive match