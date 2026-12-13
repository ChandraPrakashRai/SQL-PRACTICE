CREATE OR REPLACE VIEW student_enrollment_summary AS
SELECT s.student_id,s.full_name,COUNT(e.course_id) AS enrolled_courses,
       ROUND(AVG(e.score),2) AS average_score
FROM students s LEFT JOIN enrollments e ON e.student_id=s.student_id
GROUP BY s.student_id,s.full_name;
SELECT * FROM student_enrollment_summary;