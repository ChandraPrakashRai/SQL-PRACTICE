WITH student_averages AS (
 SELECT student_id,AVG(score) AS average_score
 FROM enrollments GROUP BY student_id
)
SELECT s.full_name,sa.average_score
FROM student_averages sa JOIN students s ON s.student_id=sa.student_id
ORDER BY sa.average_score DESC;