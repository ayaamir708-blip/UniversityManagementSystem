-- CREATE DATABASE

CREATE DATABASE StudentManagementSystem;
GO

USE StudentManagementSystem;
GO

-- DEPARTMENT TABLE

CREATE TABLE Department (
    department_id INT PRIMARY KEY IDENTITY(1,1),
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- STUDENT TABLE

CREATE TABLE Student (
    student_id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    phone_num VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    street VARCHAR(100),
    city VARCHAR(50)
);

-- INSTRUCTOR TABLE

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10,2),
    department_id INT,

    FOREIGN KEY (department_id)
    REFERENCES Department(department_id)
);

-- COURSE TABLE

CREATE TABLE Course (
    course_id INT PRIMARY KEY IDENTITY(1,1),
    course_name VARCHAR(100) NOT NULL,
    ch INT CHECK(ch > 0),
    department_id INT,

    FOREIGN KEY (department_id)
    REFERENCES Department(department_id)
);

-- SCHEDULE TABLE

CREATE TABLE Schedule (
    schedule_id INT PRIMARY KEY IDENTITY(1,1),
    course_id INT,
    day_name VARCHAR(20),
    start_time TIME,
    end_time TIME,

    FOREIGN KEY (course_id)
    REFERENCES Course(course_id)
);

-- SECTION TABLE

CREATE TABLE SectionTable (
    section_id INT PRIMARY KEY IDENTITY(1,1),
    course_id INT,
    instructor_id INT,
    section_number INT,
    capacity INT,
    start_time TIME,
    end_time TIME,

    FOREIGN KEY (course_id)
    REFERENCES Course(course_id),

    FOREIGN KEY (instructor_id)
    REFERENCES Instructor(instructor_id)
);

-- EXAM TABLE

CREATE TABLE Exam (
    exam_id INT PRIMARY KEY IDENTITY(1,1),
    section_id INT,
    course_id INT,
    exam_type VARCHAR(50),
    start_time TIME,
    end_time TIME,

    FOREIGN KEY (section_id)
    REFERENCES SectionTable(section_id),

    FOREIGN KEY (course_id)
    REFERENCES Course(course_id)
);

-- ENROLL TABLE

CREATE TABLE Enroll (
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    academic_year VARCHAR(20),
    grade VARCHAR(5),
    marks DECIMAL(5,2),

    PRIMARY KEY(student_id, course_id, semester, academic_year),

    FOREIGN KEY(student_id)
    REFERENCES Student(student_id),

    FOREIGN KEY(course_id)
    REFERENCES Course(course_id)
);

-- FEES TABLE

CREATE TABLE Fees (
    payment_id INT PRIMARY KEY IDENTITY(1,1),
    student_id INT,
    payment_status VARCHAR(20),
    payment_day DATE,

    FOREIGN KEY(student_id)
    REFERENCES Student(student_id)
);

-- INSERT DATA

INSERT INTO Department(department_name)
VALUES
('Computer Science'),
('Business'),
('Engineering');

INSERT INTO Student(name, date_of_birth, phone_num, email, street, city)
VALUES
('Aya Amir', '2002-05-10', '111111111', 'aya@gmail.com', 'Main St', 'Cairo'),

('Roaa Mohamed', '2001-07-15', '222222222', 'roaa@gmail.com', 'Sedi Gaber', 'Alex'),

('Kenzy Ayman', '2003-03-20', '333333333', 'kenzy@gmail.com', 'Main St', 'Giza');

INSERT INTO Instructor(name, email, salary, department_id)
VALUES
('Dr Marwa Mustafa', 'marwa@uni.com', 6000, 1),

('Dr Mohamed Saied', 'mohamed@uni.com', 5500, 2),

('Dr Nour', 'nour@uni.com', 7000, 3);

INSERT INTO Course(course_name, ch, department_id)
VALUES
('Database Systems', 3, 1),

('Marketing Principles', 4, 2),

('Operating Systems', 3, 3);

INSERT INTO Enroll(student_id, course_id, semester, academic_year, grade, marks)
VALUES
(1,1,'Fall','2025','A',95),

(2,2,'Fall','2025','A+',88),

(3,3,'Fall','2025','A-',91);

-- SELECT QUERIES

SELECT * FROM Student;

SELECT * FROM Course;

SELECT * FROM Instructor;

-- WHERE CLAUSE

SELECT *
FROM Student
WHERE city = 'Cairo';

-- ORDER BY

SELECT *
FROM Student
ORDER BY name ASC;

-- UPDATE

UPDATE Student
SET city = 'Alex'
WHERE student_id = 1;

-- DELETE

DELETE FROM Fees
WHERE payment_id = 1;

-- JOINS

SELECT
    Student.name AS Student_Name,
    Course.course_name,
    Enroll.grade,
    Enroll.marks
FROM Student
INNER JOIN Enroll
ON Student.student_id = Enroll.student_id
INNER JOIN Course
ON Enroll.course_id = Course.course_id;

-- AGGREGATE FUNCTIONS

SELECT COUNT(*) AS Total_Students
FROM Student;

SELECT AVG(salary) AS Average_Salary
FROM Instructor;

SELECT MAX(marks) AS Highest_Marks
FROM Enroll;

-- GROUP BY

SELECT city,
COUNT(student_id) AS Number_Of_Students
FROM Student
GROUP BY city;

-- VIEW

GO

CREATE VIEW StudentCourseView AS
SELECT
    Student.name,
    Course.course_name,
    Enroll.grade
FROM Student
JOIN Enroll
ON Student.student_id = Enroll.student_id
JOIN Course
ON Enroll.course_id = Course.course_id;

GO

-- STORED PROCEDURE

CREATE PROCEDURE GetStudents
AS
BEGIN
    SELECT * FROM Student;
END;

GO

EXEC GetStudents;

GO

-- TRIGGER

CREATE TRIGGER trg_InsertMarks
ON Enroll
INSTEAD OF INSERT
AS
BEGIN
    INSERT INTO Enroll
    (
        student_id,
        course_id,
        semester,
        academic_year,
        grade,
        marks
    )
    SELECT
        student_id,
        course_id,
        semester,
        academic_year,
        grade,
        CASE
            WHEN marks < 0 THEN 0
            ELSE marks
        END
    FROM inserted;
END;

GO

-- SHOW TABLE DATA

SELECT * FROM Department;

SELECT * FROM Student;

SELECT * FROM Instructor;

SELECT * FROM Course;

SELECT * FROM Enroll;

SELECT * FROM Fees;

-- SHOW JOIN OUTPUT

SELECT
    Student.name AS Student_Name,
    Course.course_name,
    Enroll.grade,
    Enroll.marks
FROM Student
INNER JOIN Enroll
ON Student.student_id = Enroll.student_id
INNER JOIN Course
ON Enroll.course_id = Course.course_id;

-- EXECUTE VIEW

SELECT * FROM StudentCourseView;

-- EXECUTE PROCEDURE

EXEC GetStudents;
GO
















