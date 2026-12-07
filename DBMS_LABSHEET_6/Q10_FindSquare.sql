-- Q10. Calculate square
-- Create FindSquare accepting an integer and returning its square.
-- Example: SELECT FindSquare(5);

USE CollegeDB;

DROP FUNCTION IF EXISTS FindSquare;

DELIMITER //

CREATE FUNCTION FindSquare(num INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN num * num;
END //

DELIMITER ;

-- Execute function:
SELECT FindSquare(5) AS Square;

-- Expected Output: 25

