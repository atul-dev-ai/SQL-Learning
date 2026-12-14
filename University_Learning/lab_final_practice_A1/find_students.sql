
UPDATE `Students`
SET `Semester` = 'Fall'
WHERE `Student_ID` = 3;

SELECT Student_ID, Student_Name, Semester, CGPA
FROM `Students`
WHERE `Semester` IN ('Spring', 'Fall')
    OR `CGPA` > 3.88;


SELECT Department_ID,
    COUNT(*) AS Total_Students,
    ROUND(AVG(CGPA), 2) as Average_CGPA
FROM `Students`
GROUP BY `Department_ID`
ORDER BY `Department_ID`;

SELECT `Student_ID`, `Student_Name`, `Department_ID`, `Semester`, `CGPA`
FROM `Students`
WHERE `Student_Name` LIKE 'A%';

SELECT MAX(`CGPA`) as second_Highest_CGPA
FROM `Students`
WHERE CGPA < (SELECT MAX(`CGPA`) FROM `Students`);

SELECT DISTINCT `CGPA`
FROM `Students`
ORDER BY `CGPA` DESC
LIMIT 1 OFFSET 1;

SELECT `Student_ID`, `Student_Name`, `CGPA`
FROM `Students`
WHERE `CGPA` NOT BETWEEN 3.40 AND 3.80;

SELECT `Student_ID`, `Student_Name`, `CGPA`
FROM `Students`
ORDER BY `CGPA` ASC
LIMIT 3;



SELECT department_id, department_name, budget
FROM `Department`
ORDER BY budget DESC
LIMIT 2;

SELECT department_id,
COUNT(*) AS total_Courses
FROM `Course`
GROUP BY department_id
HAVING COUNT(*) > 1;

UPDATE `Department`
SET budget = budget + 50000
WHERE department_id = 101;

SELECT * FROM `Course_Enrollment`;
SELECT `Enrollment_id`, student_id, course_id, grade
FROM `Course_Enrollment`
WHERE (grade = 'A' OR grade = 'A-');

SELECT course_id, course_name, credit
FROM `Course`
WHERE course_name LIKE 'Data%';

SELECT course_id, course_name, department_id
FROM `Course`
WHERE department_id NOT IN (101, 103);

