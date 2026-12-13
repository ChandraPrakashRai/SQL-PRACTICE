SELECT COUNT(*) AS student_count FROM students;
SELECT AVG(age) AS average_age FROM students;
SELECT MIN(age) AS youngest,MAX(age) AS oldest FROM students;
SELECT city,COUNT(*) AS students_per_city FROM students GROUP BY city ORDER BY students_per_city DESC;
SELECT city,COUNT(*) FROM students GROUP BY city HAVING COUNT(*) >= 2;