-- Q13. Find Age Category
-- Create AgeCategory: age >= 18 -> Adult; age < 18 -> Minor.

USE CollegeDB;

DROP FUNCTION IF EXISTS AgeCategory;

DELIMITER //

CREATE FUNCTION AgeCategory(age INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF age >= 18 THEN
        RETURN 'Adult';
    ELSE
        RETURN 'Minor';
    END IF;
END //

DELIMITER ;

-- Execute function:
SELECT AgeCategory(20) AS Category;

-- Expected Output: Adult

