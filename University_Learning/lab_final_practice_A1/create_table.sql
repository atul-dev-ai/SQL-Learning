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