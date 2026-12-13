SELECT CURRENT_DATE,CURRENT_TIMESTAMP;
SELECT full_name,admission_date,EXTRACT(YEAR FROM admission_date) AS admission_year,
       AGE(CURRENT_DATE,admission_date) AS time_since_admission
FROM students;
SELECT * FROM students WHERE admission_date >= DATE_TRUNC('year',CURRENT_DATE)::date;