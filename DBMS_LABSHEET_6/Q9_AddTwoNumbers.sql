-- Q9. Add two numbers
-- Create AddTwoNumbers accepting two integers and returning their sum.
-- Example: SELECT AddTwoNumbers(10, 20);

USE CollegeDB;

DROP FUNCTION IF EXISTS AddTwoNumbers;

DELIMITER //

CREATE FUNCTION AddTwoNumbers(a INT, b INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN a + b;
END //

DELIMITER ;

-- Execute function:
SELECT AddTwoNumbers(10, 20) AS Sum;

-- Expected Output: 30

