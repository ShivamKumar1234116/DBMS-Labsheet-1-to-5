-- Part E — Triggers: Question 7
-- Create a BEFORE UPDATE trigger that prevents ConsultationFee from becoming negative.
-- Test the trigger with an invalid UPDATE.

USE Hospital_Cursor_Trigger_Lab;

DROP TRIGGER IF EXISTS trg_doctors_before_update_no_negative_fee;

DELIMITER //

CREATE TRIGGER trg_doctors_before_update_no_negative_fee
BEFORE UPDATE ON Doctors
FOR EACH ROW
BEGIN
    IF NEW.ConsultationFee < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: ConsultationFee cannot be updated to a negative value.';
    END IF;
END //

DELIMITER ;

-- Test with an invalid UPDATE (expected to fail with SQLSTATE 45000):
UPDATE Doctors
SET ConsultationFee = -100.00
WHERE DoctorID = 201;

