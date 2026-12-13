SELECT full_name,UPPER(full_name),LOWER(full_name),LENGTH(full_name),TRIM(full_name) FROM students;
SELECT CONCAT(full_name,' - ',city) AS student_location FROM students;