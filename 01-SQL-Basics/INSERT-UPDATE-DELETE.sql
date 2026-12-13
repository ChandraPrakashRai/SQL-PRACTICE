INSERT INTO students (full_name,email,age,city)
VALUES ('Aarav Sharma','aarav@example.com',21,'Noida');
UPDATE students SET city='Greater Noida' WHERE email='aarav@example.com';
-- Check the WHERE condition before deleting.
DELETE FROM students WHERE email='aarav@example.com';
SELECT * FROM students;