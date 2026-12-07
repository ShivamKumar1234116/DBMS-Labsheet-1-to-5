-- Q12. Find Grade
-- Create StudentGrade: >=90 A, >=75 B, >=60 C, <60 D.

USE CollegeDB;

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

-- Execute function:
SELECT StudentGrade(85) AS Grade;

-- Expected Output: B

