-- Q11. Check Pass/Fail
-- Create ResultStatus accepting marks and returning Pass for >= 50, otherwise Fail.

USE CollegeDB;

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

-- Execute function:
SELECT ResultStatus(75) AS Status;

-- Expected Output: Pass

