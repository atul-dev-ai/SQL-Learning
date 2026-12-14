
-- Insert data into Departments
INSERT INTO `Departments` (`Department_ID`, `Department_Name`, `Faculty_Count`, `Building_name`,`Budget`)
VALUES
(1, 'CIS', 15, 'AB4', 10000000),
(2, 'CSE', 10, 'AB1', 60000000),
(3, 'English', 8, 'AB3', 3000000);

-- Inser data into Students
INSERT INTO `Students` (`Student_ID`, `Student_Name`, `Department_ID`, `Semester`, `CGPA`) 
VALUES
(1, 'Atul Paul', 1, 'Spring', 3.75),
(2, 'Aditya Paul', 3, 'Spring', 3.50),
(3, 'Anik Paul', 2, 'Spring', 3.90),
(4, 'Shams', 1, 'Spring', 3.10),
(5, 'Shakila', 1, 'Spring', 3.45),
(6, 'Je Bi', 3, 'Spring', 3.25);

-- Inert into Course_Enrollments
INSERT INTO `Course_Enrollments` (`Enrollment_ID`, `Student_ID`, `Course_ID`, `Grade`, `Semester`) 
VALUES
(1, 1, 'CIS101', 'A', 'Spring'),
(2, 2, 'CIS201', 'A+', 'Summer'),
(3, 3, 'CSE102', 'A-', 'Fall'),
(4, 4, 'MAT101', 'B+', 'Spring'),
(5, 5, 'FIN232', 'A', 'Summer');

INSERT INTO `Department` (department_id, department_name, faculty_count, building_name, budget) 
VALUES
(101, 'CIS', 15, 'AB4', 1000000),
(102, 'CSE', 20, 'AB1', 3000000),
(103, 'EEE', 8, 'AB2', 3000000);

INSERT INTO `Course` (course_id, course_name, credit, department_id, teacher_id)
VALUES
('FIN232', 'Financial Management System', 3, 101, 201),
('CIS122', 'Database Management System', 3, 102, 202),
('CIS342', 'Data Structure Lab', 1, 103, 203),
('ENG102', 'English Language', 2, 101, 205);

INSERT INTO `Course_Enrollment` (`Enrollment_id`, student_id, course_id, grade, semester)
VALUES
(1, 1, 'FIN232', 'A+', 'Spring'),
(2, 2, 'CIS122', 'A', 'Summer'),
(3, 3, 'CIS342', 'A-', 'Fall'),
(4, 4, 'ENG102', 'A+', 'Spring'),
(5, 5, 'FIN232', 'A', 'Summer');