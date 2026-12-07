-- Section 9: Five-Minute Challenge
-- 1. Create a procedure GetFemaleStudents that displays all female students.
-- 2. Create a function DoubleMarks that accepts marks and returns marks * 2.
-- 3. Execute both and verify the Result Grid.

USE CollegeDB;

-- 1. Procedure: GetFemaleStudents
DROP PROCEDURE IF EXISTS GetFemaleStudents;

DELIMITER //

CREATE PROCEDURE GetFemaleStudents()
BEGIN
    SELECT *
    FROM Student
    WHERE Gender = 'Female';
END //

DELIMITER ;

-- 2. Function: DoubleMarks
DROP FUNCTION IF EXISTS DoubleMarks;

DELIMITER //

CREATE FUNCTION DoubleMarks(marks DECIMAL(5,2))
RETURNS DECIMAL(6,2)
DETERMINISTIC
BEGIN
    RETURN marks * 2;
END //

DELIMITER ;

-- 3. Execute both and verify:
CALL GetFemaleStudents();

-- Expected Output for GetFemaleStudents():
-- +-----------+-------------+------+--------+-------+--------+-----------------+
-- | StudentID | StudentName | Age  | Gender | Marks | DeptID | Email           |
-- +-----------+-------------+------+--------+-------+--------+-----------------+
-- |         2 | Priya       |   21 | Female | 92.00 |    102 | priya@gmail.com |
-- |         4 | Neha        |   22 | Female | 88.00 |    103 | neha@gmail.com  |
-- |         6 | Sneha       |   21 | Female | 95.00 |    102 | sneha@gmail.com |
-- |         8 | Pooja       |   20 | Female | 81.00 |    104 | pooja@gmail.com |
-- +-----------+-------------+------+--------+-------+--------+-----------------+

SELECT DoubleMarks(85.50) AS Doubled_Marks;

SELECT
    StudentName,
    Marks,
    DoubleMarks(Marks) AS Doubled_Marks
FROM Student;

