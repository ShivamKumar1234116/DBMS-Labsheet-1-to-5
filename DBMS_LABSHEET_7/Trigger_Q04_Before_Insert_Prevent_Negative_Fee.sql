-- Part E — Triggers: Question 4
-- Create a BEFORE INSERT trigger that prevents a doctor from being inserted with a negative ConsultationFee.
-- Use SIGNAL SQLSTATE '45000' with a meaningful message and test it.

USE Hospital_Cursor_Trigger_Lab;

DROP TRIGGER IF EXISTS trg_doctors_before_insert_no_negative_fee;

DELIMITER //

CREATE TRIGGER trg_doctors_before_insert_no_negative_fee
BEFORE INSERT ON Doctors
FOR EACH ROW
BEGIN
    IF NEW.ConsultationFee < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: ConsultationFee cannot be negative when inserting a doctor.';
    END IF;
END //

DELIMITER ;

-- Test with an invalid negative ConsultationFee (expected to fail with SQLSTATE 45000):
INSERT INTO Doctors (DoctorID, DoctorName, Department, ConsultationFee, Status)
VALUES (209, 'Dr. Invalid', 'Cardiology', -500.00, 'Active');

