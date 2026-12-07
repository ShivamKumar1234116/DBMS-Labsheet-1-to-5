-- Q2. Create a function age_category(age) that returns Child, Adult, or Senior
-- according to rules you define. Apply it to every patient.
-- Rules defined:
--   age < 18        -> 'Child'
--   18 <= age < 60  -> 'Adult'
--   age >= 60       -> 'Senior'

USE Hospital_Functions_Lab;

DROP FUNCTION IF EXISTS age_category;

DELIMITER //

CREATE FUNCTION age_category(age INT)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    IF age < 18 THEN
        RETURN 'Child';
    ELSEIF age < 60 THEN
        RETURN 'Adult';
    ELSE
        RETURN 'Senior';
    END IF;
END //

DELIMITER ;

-- Apply it to every patient:
SELECT
    PatientID,
    PatientName,
    Age,
    age_category(Age) AS AgeCategory
FROM Patients;

-- Test Senior boundary separately:
SELECT age_category(65) AS SampleSeniorCategory;

