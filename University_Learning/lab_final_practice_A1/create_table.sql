-- Active: 1787999216968@@127.0.0.1@3306@Course_Offer_22A2
-- Parent Table
CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(150) NOT NULL,
    Faculty_Count INT,
    Building_name VARCHAR(100),
    Budget DECIMAL(12, 2)
)

-- Students Table
CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Department_ID INT,
    Semester VARCHAR(30),
    CGPA DECIMAL(3, 2),
    Foreign Key (department_ID) REFERENCES Departments(Department_ID)
);

-- Course_Enrollments Table
CREATE TABLE Course_Enrollments (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT,
    Course_ID VARCHAR(10),
    Semester VARCHAR(30),
    Foreign Key (Student_ID) REFERENCES Students(Student_ID)
);

ALTER TABLE `Course_Enrollments` ADD COLUMN Grade VARCHAR(5);

CREATE TABLE Department (
    department_id BIGINT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    faculty_count INT,
    building_name VARCHAR(100),
    budget DECIMAL(12, 2)
);

CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credit INT,
    department_id BIGINT,
    teacher_id INT,
    FOREIGN KEY(department_id) REFERENCES Department(department_id)
);

CREATE TABLE Course_Enrollment (
    Enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id VARCHAR(10),
    semester VARCHAR(20),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

ALTER TABLE `Course_Enrollment`
ADD COLUMN grade VARCHAR(5);