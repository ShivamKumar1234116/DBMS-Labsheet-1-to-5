-- Q4. Display student by ID
-- Create GetStudent accepting StudentID and displaying that student's information.
-- Example: CALL GetStudent(3);

USE CollegeDB;

DROP PROCEDURE IF EXISTS GetStudent;

DELIMITER //

CREATE PROCEDURE GetStudent(IN sid INT)
BEGIN
    SELECT *
    FROM Student
    WHERE StudentID = sid;
END //

DELIMITER ;

-- Execute procedure:
CALL GetStudent(3);

-- Expected Output:
-- +-----------+-------------+------+--------+-------+--------+-----------------+
-- | StudentID | StudentName | Age  | Gender | Marks | DeptID | Email           |
-- +-----------+-------------+------+--------+-------+--------+-----------------+
-- |         3 | Rahul       |   19 | Male   | 76.50 |    101 | rahul@gmail.com |
-- +-----------+-------------+------+--------+-------+--------+-----------------+

