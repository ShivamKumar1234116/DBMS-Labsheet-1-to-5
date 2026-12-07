-- Q9. Create a stored procedure patient_report() that displays PatientID, PatientName, Age,
-- BMI using your BMI function, and age category using your age_category function.
-- Note: Ensure calculate_bmi() (Q1) and age_category() (Q2) are created first.
-- Note: Patients table stores WeightKg without a HeightM column, so a standard reference
-- height of 1.65 m is passed to calculate_bmi(WeightKg, 1.65).

USE Hospital_Functions_Lab;

DROP PROCEDURE IF EXISTS patient_report;

DELIMITER //

CREATE PROCEDURE patient_report()
BEGIN
    SELECT
        PatientID,
        PatientName,
        Age,
        calculate_bmi(WeightKg, 1.65) AS BMI_At_1_65m,
        age_category(Age) AS AgeCategory
    FROM Patients;
END //

DELIMITER ;

-- Execute and verify report:
CALL patient_report();

