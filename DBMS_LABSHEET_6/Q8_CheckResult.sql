-- Q8. Check pass/fail
-- Create CheckResult accepting StudentID. Marks >= 50 -> Pass; otherwise Fail.

USE CollegeDB;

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

-- Execute procedure:
CALL CheckResult(1);

-- Expected Output:
-- +--------+
-- | Result |
-- +--------+
-- | Pass   |
-- +--------+

