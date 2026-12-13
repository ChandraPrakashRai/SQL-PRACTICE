SELECT s.full_name,e.course_id,e.score,
 RANK() OVER (PARTITION BY e.course_id ORDER BY e.score DESC) AS course_rank,
 ROW_NUMBER() OVER (PARTITION BY e.course_id ORDER BY e.score DESC) AS row_num
FROM enrollments e JOIN students s ON s.student_id=e.student_id;
SELECT student_id,course_id,score,
 SUM(score) OVER (PARTITION BY student_id ORDER BY course_id) AS running_total
FROM enrollments;