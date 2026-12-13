# Student Management System

A PostgreSQL mini-project modelling students, courses and enrollments with scores.

## Files
- schema.sql — tables, primary/foreign keys and constraints
- sample-data.sql — demonstration records
- queries.sql — joins, aggregation, subqueries and window-function reports

## Run
Connect to a PostgreSQL database and execute in this order:
1. schema.sql
2. sample-data.sql
3. queries.sql

Example:
```bash
psql -d student_management -f schema.sql
psql -d student_management -f sample-data.sql
psql -d student_management -f queries.sql
```

A student can have many enrollments; a course can have many enrollments. The unique student/course pair prevents duplicate enrollment. Deleting a student cascades to their enrollments.