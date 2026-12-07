-- Part E — Triggers: Question 10
-- Create and test a trigger of your choice that demonstrates a useful hospital data-validation or auditing rule.
--
-- Rule Chosen (Auditing Rule):
-- Automatically audit every Status change of a doctor (e.g., Active -> Review or Inactive)
-- into the Doctor_Audit table with ActionType = 'STATUS_CHANGE', along with the doctor's fee at that time.
-- This helps hospital administration track when a doctor becomes Active, On Leave, Inactive, or under Review.

USE Hospital_Cursor_Trigger_Lab;

DROP TRIGGER IF EXISTS trg_doctors_after_update_status_audit;

DELIMITER //

CREATE TRIGGER trg_doctors_after_update_status_audit
AFTER UPDATE ON Doctors
FOR EACH ROW
BEGIN
    IF NOT (OLD.Status <=> NEW.Status) THEN
        INSERT INTO Doctor_Audit (DoctorID, ActionType, OldFee, NewFee)
        VALUES (NEW.DoctorID, 'STATUS_CHANGE', OLD.ConsultationFee, NEW.ConsultationFee);
    END IF;
END //

DELIMITER ;

-- Test by changing a doctor's Status and verifying Doctor_Audit:
UPDATE Doctors
SET Status = 'On Leave'
WHERE DoctorID = 203;

SELECT * FROM Doctor_Audit WHERE ActionType = 'STATUS_CHANGE';

