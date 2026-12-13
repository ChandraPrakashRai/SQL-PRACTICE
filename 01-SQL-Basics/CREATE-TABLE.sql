CREATE TABLE students (
 student_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 full_name VARCHAR(100) NOT NULL,
 email VARCHAR(150) UNIQUE NOT NULL,
 age INT CHECK (age >= 16),
 city VARCHAR(80),
 admission_date DATE DEFAULT CURRENT_DATE
);
-- psql: \d students