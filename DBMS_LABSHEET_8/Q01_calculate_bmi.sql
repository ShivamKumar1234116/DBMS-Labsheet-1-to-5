-- Q1. Create a function calculate_bmi(weight_kg, height_m) that returns BMI.
-- Test it with suitable values and record the result.

USE Hospital_Functions_Lab;

DROP FUNCTION IF EXISTS calculate_bmi;

DELIMITER //

CREATE FUNCTION calculate_bmi(weight_kg DECIMAL(5,2), height_m DECIMAL(4,2))
RETURNS DECIMAL(5,2)
DETERMINISTIC
BEGIN
    IF height_m IS NULL OR height_m <= 0 OR weight_kg IS NULL THEN
        RETURN NULL;
    END IF;

    RETURN ROUND(weight_kg / (height_m * height_m), 2);
END //

DELIMITER ;

-- Verify routine definition:
SHOW CREATE FUNCTION calculate_bmi;

-- Test with suitable values:
SELECT calculate_bmi(55.5, 1.65) AS BMI_Asha;   -- Expected: 20.39
SELECT calculate_bmi(72.0, 1.75) AS BMI_Rohan;  -- Expected: 23.51
SELECT calculate_bmi(85.0, 1.70) AS BMI_Vivek;  -- Expected: 29.41

