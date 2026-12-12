
SELECT city, COUNT(student_id) as total_students
FROM `Students`
GROUP BY city
HAVING COUNT (student_id) > 1;

