-- Part E — Triggers: Question 9
-- Create an AFTER UPDATE trigger that records an audit event when a doctor's Department changes.
-- Change one department and verify the audit table.

USE Hospital_Cursor_Trigger_Lab;

DROP TRIGGER IF EXISTS trg_doctors_after_update_dept_audit;

DELIMITER //

CREATE TRIGGER trg_doctors_after_update_dept_audit
AFTER UPDATE ON Doctors
FOR EACH ROW
BEGIN
    IF NOT (OLD.Department <=> NEW.Department) THEN
        INSERT INTO Doctor_Audit (DoctorID, ActionType, OldFee, NewFee)
        VALUES (NEW.DoctorID, 'DEPARTMENT_CHANGE', OLD.ConsultationFee, NEW.ConsultationFee);
    END IF;
END //

DELIMITER ;

-- Test by changing one doctor's Department and verifying Doctor_Audit:
UPDATE Doctors
SET Department = 'Neurology'
WHERE DoctorID = 204;

SELECT * FROM Doctor_Audit;

