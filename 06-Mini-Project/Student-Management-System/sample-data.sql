INSERT INTO students(full_name,email,city,admission_date) VALUES
('Aarav Sharma','aarav@example.com','Noida','2026-01-10'),
('Diya Verma','diya@example.com','Delhi','2026-01-12'),
('Kabir Singh','kabir@example.com','Ghaziabad','2026-02-01'),
('Meera Gupta','meera@example.com','Noida','2026-02-05');
INSERT INTO courses(course_name,fee) VALUES
('SQL Fundamentals',2500),('Database Design',3500),('Backend Development',5000);
INSERT INTO enrollments(student_id,course_id,enrollment_date,score) VALUES
(1,1,'2026-01-15',91),(1,2,'2026-01-20',86),(2,1,'2026-01-16',88),
(2,3,'2026-02-02',79),(3,2,'2026-02-10',94);