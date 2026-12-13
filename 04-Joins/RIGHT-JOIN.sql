-- Keep every course, including courses with no enrollments.
SELECT c.course_id,c.course_name,e.student_id
FROM enrollments e RIGHT JOIN courses c ON c.course_id=e.course_id
ORDER BY c.course_id;
-- This can often be rewritten by reversing table order and using LEFT JOIN.