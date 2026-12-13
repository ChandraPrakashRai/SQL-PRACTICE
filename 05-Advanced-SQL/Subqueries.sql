SELECT s.full_name,e.score
FROM students s JOIN enrollments e ON e.student_id=s.student_id
WHERE e.score > (SELECT AVG(score) FROM enrollments);
SELECT full_name FROM students
WHERE student_id IN (SELECT student_id FROM enrollments WHERE score >= 80);