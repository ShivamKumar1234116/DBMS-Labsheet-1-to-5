-- Q3. Create a function consultation_with_tax(fee, tax_percent) that returns the
-- consultation fee after adding the supplied tax percentage.
-- Display original and calculated fees.

USE Hospital_Functions_Lab;

DROP FUNCTION IF EXISTS consultation_with_tax;

DELIMITER //

CREATE FUNCTION consultation_with_tax(fee DECIMAL(10,2), tax_percent DECIMAL(5,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN ROUND(fee + (fee * tax_percent / 100), 2);
END //

DELIMITER ;

-- Display original and calculated fees (e.g., 18% tax):
SELECT
    PatientID,
    PatientName,
    ConsultationFee AS OriginalFee,
    consultation_with_tax(ConsultationFee, 18) AS FeeWith18PercentTax
FROM Patients;

