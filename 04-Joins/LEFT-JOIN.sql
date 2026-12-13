-- Keep every student, including students without enrollments.
SELECT s.student_id,s.full_name,e.course_id,e.score
FROM students s LEFT JOIN enrollments e ON e.student_id=s.student_id
ORDER BY s.student_id;