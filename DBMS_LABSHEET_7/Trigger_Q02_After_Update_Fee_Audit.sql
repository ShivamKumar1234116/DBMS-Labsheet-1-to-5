-- Part E — Triggers: Question 2
-- Create an AFTER UPDATE trigger that records OLD and NEW ConsultationFee values
-- whenever a doctor's fee changes. Update one doctor and verify Doctor_Audit.

USE Hospital_Cursor_Trigger_Lab;

DROP TRIGGER IF EXISTS trg_doctors_after_update_fee;

DELIMITER //

CREATE TRIGGER trg_doctors_after_update_fee
AFTER UPDATE ON Doctors
FOR EACH ROW
BEGIN
    IF NOT (OLD.ConsultationFee <=> NEW.ConsultationFee) THEN
        INSERT INTO Doctor_Audit (DoctorID, ActionType, OldFee, NewFee)
        VALUES (NEW.DoctorID, 'FEE_UPDATE', OLD.ConsultationFee, NEW.ConsultationFee);
    END IF;
END //

DELIMITER ;

-- Test by updating one doctor's ConsultationFee and verifying Doctor_Audit:
UPDATE Doctors
SET ConsultationFee = 1250.00
WHERE DoctorID = 201;

SELECT * FROM Doctor_Audit;

