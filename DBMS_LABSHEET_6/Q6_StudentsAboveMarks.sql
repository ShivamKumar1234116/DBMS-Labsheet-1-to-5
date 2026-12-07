-- Q6. Students above a given mark
-- Create StudentsAboveMarks accepting a minimum mark and displaying students with Marks greater than it.
-- Example: CALL StudentsAboveMarks(80);

USE CollegeDB;

DROP PROCEDURE IF EXISTS StudentsAboveMarks;

DELIMITER //

CREATE PROCEDURE StudentsAboveMarks(IN minimum_marks DECIMAL(5,2))
BEGIN
    SELECT *
    FROM Student
    WHERE Marks > minimum_marks;
END //

DELIMITER ;

-- Execute procedure:
CALL StudentsAboveMarks(80);

-- Expected Output: Students with Marks > 80 (Amit 85.50, Priya 92.00, Neha 88.00, Sneha 95.00, Pooja 81.00).

