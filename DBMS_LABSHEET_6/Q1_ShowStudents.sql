-- Q1. Display all students
-- Create ShowStudents to display all records from Student.

USE CollegeDB;

DROP PROCEDURE IF EXISTS ShowStudents;

DELIMITER //

CREATE PROCEDURE ShowStudents()
BEGIN
    SELECT * FROM Student;
END //

DELIMITER ;

-- Execute procedure:
CALL ShowStudents();

-- Expected Output: All 8 rows from the Student table.

