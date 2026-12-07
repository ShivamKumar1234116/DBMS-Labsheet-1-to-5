-- Q2. Display all departments
-- Create ShowDepartments to display all records from Department.

USE CollegeDB;

DROP PROCEDURE IF EXISTS ShowDepartments;

DELIMITER //

CREATE PROCEDURE ShowDepartments()
BEGIN
    SELECT * FROM Department;
END //

DELIMITER ;

-- Execute procedure:
CALL ShowDepartments();

-- Expected Output: All 4 rows from the Department table.

