-- Student list
SELECT * FROM students ORDER BY student_id;
-- Student course details
SELECT s.full_name,c.course_name,e.score FROM enrollments e
JOIN students s ON s.student_id=e.student_id JOIN courses c ON c.course_id=e.course_id;
-- Include students with no enrollments
SELECT s.full_name,COUNT(e.enrollment_id) AS course_count FROM students s
LEFT JOIN enrollments e ON e.student_id=s.student_id GROUP BY s.student_id,s.full_name;
-- Average score by course
SELECT c.course_name,ROUND(AVG(e.score),2) AS average_score FROM courses c
LEFT JOIN enrollments e ON e.course_id=c.course_id GROUP BY c.course_id,c.course_name;
-- Above-average scores
SELECT s.full_name,e.score FROM students s JOIN enrollments e ON e.student_id=s.student_id
WHERE e.score > (SELECT AVG(score) FROM enrollments) ORDER BY e.score DESC;
-- Rank students in each course
SELECT c.course_name,s.full_name,e.score,
DENSE_RANK() OVER(PARTITION BY c.course_id ORDER BY e.score DESC) AS course_rank
FROM enrollments e JOIN students s ON s.student_id=e.student_id
JOIN courses c ON c.course_id=e.course_id;
-- Total value of course enrollments
SELECT SUM(c.fee) AS total_enrollment_value FROM enrollments e JOIN courses c ON c.course_id=e.course_id;