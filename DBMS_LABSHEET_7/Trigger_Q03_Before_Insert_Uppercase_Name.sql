-- Part E — Triggers: Question 3
-- Create a BEFORE INSERT trigger that converts DoctorName to uppercase before the doctor is stored.
-- Insert a test doctor using a lowercase name and verify the result.

USE Hospital_Cursor_Trigger_Lab;

DROP TRIGGER IF EXISTS trg_doctors_before_insert_upper_name;

DELIMITER //

CREATE TRIGGER trg_doctors_before_insert_upper_name
BEFORE INSERT ON Doctors
FOR EACH ROW
BEGIN
    SET NEW.DoctorName = UPPER(NEW.DoctorName);
END //

DELIMITER ;

-- Test by inserting a doctor with a lowercase name and verifying:
INSERT INTO Doctors (DoctorID, DoctorName, Department, ConsultationFee, Status)
VALUES (208, 'dr. harsh', 'Neurology', 1400.00, 'Active');

SELECT * FROM Doctors WHERE DoctorID = 208;

