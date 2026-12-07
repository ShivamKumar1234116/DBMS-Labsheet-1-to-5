-- Q5. Display students from a department
-- Create GetStudentsByDept accepting DeptID.
-- Example: CALL GetStudentsByDept(102);

USE CollegeDB;

DROP PROCEDURE IF EXISTS GetStudentsByDept;

DELIMITER //

CREATE PROCEDURE GetStudentsByDept(IN dept INT)
BEGIN
    SELECT *
    FROM Student
    WHERE DeptID = dept;
END //

DELIMITER ;

-- Execute procedure:
CALL GetStudentsByDept(102);

-- Expected Output:
-- +-----------+-------------+------+--------+-------+--------+-----------------+
-- | StudentID | StudentName | Age  | Gender | Marks | DeptID | Email           |
-- +-----------+-------------+------+--------+-------+--------+-----------------+
-- |         2 | Priya       |   21 | Female | 92.00 |    102 | priya@gmail.com |
-- |         6 | Sneha       |   21 | Female | 95.00 |    102 | sneha@gmail.com |
-- +-----------+-------------+------+--------+-------+--------+-----------------+

