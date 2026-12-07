-- ============================================================
-- Database Technologies Practice Sheet — 6 (MCA105P)
-- Stored Procedures & Functions — Complete Runnable Script
-- ============================================================

-- ============================================================
-- Section 2: Database Setup (Parts A, B, C, D)
-- ============================================================
DROP DATABASE IF EXISTS CollegeDB;
CREATE DATABASE CollegeDB;
USE CollegeDB;

CREATE TABLE Department
(
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL,
    Location VARCHAR(50)
);

CREATE TABLE Student
(
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Marks DECIMAL(5,2),
    DeptID INT,
    Email VARCHAR(100),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

CREATE TABLE Course
(
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    Credits INT
);

INSERT INTO Department
VALUES
(101, 'Computer Science', 'Block A'),
(102, 'Pharmacy', 'Block B'),
(103, 'Commerce', 'Block C'),
(104, 'Mathematics', 'Block D');

INSERT INTO Student
VALUES
(1, 'Amit', 20, 'Male', 85.50, 101, 'amit@gmail.com'),
(2, 'Priya', 21, 'Female', 92.00, 102, 'priya@gmail.com'),
(3, 'Rahul', 19, 'Male', 76.50, 101, 'rahul@gmail.com'),
(4, 'Neha', 22, 'Female', 88.00, 103, 'neha@gmail.com'),
(5, 'Arjun', 20, 'Male', 69.50, 104, 'arjun@gmail.com'),
(6, 'Sneha', 21, 'Female', 95.00, 102, 'sneha@gmail.com'),
(7, 'Rohit', 23, 'Male', 72.00, 103, 'rohit@gmail.com'),
(8, 'Pooja', 20, 'Female', 81.00, 104, 'pooja@gmail.com');

INSERT INTO Course
VALUES
(201, 'Database Management System', 4),
(202, 'Python Programming', 4),
(203, 'Mathematics', 3),
(204, 'Computer Networks', 3),
(205, 'Data Structures', 4);

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Course;

-- ============================================================
-- Section A — Stored Procedures (Q1 - Q8)
-- ============================================================

-- Q1. ShowStudents
DROP PROCEDURE IF EXISTS ShowStudents;
DELIMITER //
CREATE PROCEDURE ShowStudents()
BEGIN
    SELECT * FROM Student;
END //
DELIMITER ;
CALL ShowStudents();

-- Q2. ShowDepartments
DROP PROCEDURE IF EXISTS ShowDepartments;
DELIMITER //
CREATE PROCEDURE ShowDepartments()
BEGIN
    SELECT * FROM Department;
END //
DELIMITER ;
CALL ShowDepartments();

-- Q3. ShowCourses
DROP PROCEDURE IF EXISTS ShowCourses;
DELIMITER //
CREATE PROCEDURE ShowCourses()
BEGIN
    SELECT * FROM Course;
END //
DELIMITER ;
CALL ShowCourses();

-- Q4. GetStudent
DROP PROCEDURE IF EXISTS GetStudent;
DELIMITER //
CREATE PROCEDURE GetStudent(IN sid INT)
BEGIN
    SELECT *
    FROM Student
    WHERE StudentID = sid;
END //
DELIMITER ;
CALL GetStudent(3);

-- Q5. GetStudentsByDept
DROP PROCEDURE IF EXISTS GetStudentsByDept;
DELIMITER //
CREATE PROCEDURE GetStudentsByDept(IN dept INT)
BEGIN
    SELECT *
    FROM Student
    WHERE DeptID = dept;
END //
DELIMITER ;
CALL GetStudentsByDept(102);

-- Q6. StudentsAboveMarks
DROP PROCEDURE IF EXISTS StudentsAboveMarks;
DELIMITER //
CREATE PROCEDURE StudentsAboveMarks(IN minimum_marks DECIMAL(5,2))
BEGIN
    SELECT *
    FROM Student
    WHERE Marks > minimum_marks;
END //
DELIMITER ;
CALL StudentsAboveMarks(80);

-- Q7. TotalStudents
DROP PROCEDURE IF EXISTS TotalStudents;
DELIMITER //
CREATE PROCEDURE TotalStudents()
BEGIN
    DECLARE total INT;

    SELECT COUNT(*)
    INTO total
    FROM Student;

    SELECT total AS Total_Students;
END //
DELIMITER ;
CALL TotalStudents();

-- Q8. CheckResult
DROP PROCEDURE IF EXISTS CheckResult;
DELIMITER //
CREATE PROCEDURE CheckResult(IN sid INT)
BEGIN
    DECLARE student_marks DECIMAL(5,2);

    SELECT Marks
    INTO student_marks
    FROM Student
    WHERE StudentID = sid;

    IF student_marks >= 50 THEN
        SELECT 'Pass' AS Result;
    ELSE
        SELECT 'Fail' AS Result;
    END IF;
END //
DELIMITER ;
CALL CheckResult(1);

-- ============================================================
-- Section B — Functions (Q9 - Q15)
-- ============================================================

-- Q9. AddTwoNumbers
DROP FUNCTION IF EXISTS AddTwoNumbers;
DELIMITER //
CREATE FUNCTION AddTwoNumbers(a INT, b INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN a + b;
END //
DELIMITER ;
SELECT AddTwoNumbers(10, 20) AS Sum;

-- Q10. FindSquare
DROP FUNCTION IF EXISTS FindSquare;
DELIMITER //
CREATE FUNCTION FindSquare(num INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN num * num;
END //
DELIMITER ;
SELECT FindSquare(5) AS Square;

-- Q11. ResultStatus
DROP FUNCTION IF EXISTS ResultStatus;
DELIMITER //
CREATE FUNCTION ResultStatus(marks DECIMAL(5,2))
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    IF marks >= 50 THEN
        RETURN 'Pass';
    ELSE
        RETURN 'Fail';
    END IF;
END //
DELIMITER ;
SELECT ResultStatus(75) AS Status;

-- Q12. StudentGrade
DROP FUNCTION IF EXISTS StudentGrade;
DELIMITER //
CREATE FUNCTION StudentGrade(marks DECIMAL(5,2))
RETURNS VARCHAR(5)
DETERMINISTIC
BEGIN
    IF marks >= 90 THEN
        RETURN 'A';
    ELSEIF marks >= 75 THEN
        RETURN 'B';
    ELSEIF marks >= 60 THEN
        RETURN 'C';
    ELSE
        RETURN 'D';
    END IF;
END //
DELIMITER ;
SELECT StudentGrade(85) AS Grade;

-- Q13. AgeCategory
DROP FUNCTION IF EXISTS AgeCategory;
DELIMITER //
CREATE FUNCTION AgeCategory(age INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF age >= 18 THEN
        RETURN 'Adult';
    ELSE
        RETURN 'Minor';
    END IF;
END //
DELIMITER ;
SELECT AgeCategory(20) AS Category;

-- Q14. CalculateBonus
DROP FUNCTION IF EXISTS CalculateBonus;
DELIMITER //
CREATE FUNCTION CalculateBonus(marks DECIMAL(5,2))
RETURNS INT
DETERMINISTIC
BEGIN
    IF marks >= 90 THEN
        RETURN 1000;
    ELSEIF marks >= 75 THEN
        RETURN 500;
    ELSE
        RETURN 200;
    END IF;
END //
DELIMITER ;
SELECT CalculateBonus(85) AS Bonus;

-- Q15. Display student name, marks and grade
SELECT
    StudentName,
    Marks,
    StudentGrade(Marks) AS Grade
FROM Student;

-- ============================================================
-- Section 9 — Five-Minute Challenge
-- ============================================================

-- Challenge 1. GetFemaleStudents
DROP PROCEDURE IF EXISTS GetFemaleStudents;
DELIMITER //
CREATE PROCEDURE GetFemaleStudents()
BEGIN
    SELECT *
    FROM Student
    WHERE Gender = 'Female';
END //
DELIMITER ;
CALL GetFemaleStudents();

-- Challenge 2. DoubleMarks
DROP FUNCTION IF EXISTS DoubleMarks;
DELIMITER //
CREATE FUNCTION DoubleMarks(marks DECIMAL(5,2))
RETURNS DECIMAL(6,2)
DETERMINISTIC
BEGIN
    RETURN marks * 2;
END //
DELIMITER ;
SELECT DoubleMarks(85.50) AS Doubled_Marks;
SELECT StudentName, Marks, DoubleMarks(Marks) AS Doubled_Marks FROM Student;

