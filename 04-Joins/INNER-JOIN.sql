-- Only matching records from both tables.
SELECT s.student_id,s.full_name,e.course_id,e.score
FROM students s INNER JOIN enrollments e ON e.student_id=s.student_id;