-- Q7. Display total number of students
-- Create TotalStudents to calculate and display the total number of students.

USE CollegeDB;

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

-- Execute procedure:
CALL TotalStudents();

-- Expected Output:
-- +----------------+
-- | Total_Students |
-- +----------------+
-- |              8 |
-- +----------------+

