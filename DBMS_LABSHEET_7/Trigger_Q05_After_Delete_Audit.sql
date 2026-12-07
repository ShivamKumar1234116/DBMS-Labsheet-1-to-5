-- Part E — Triggers: Question 5
-- Create an AFTER DELETE trigger that records the deleted DoctorID and OLD ConsultationFee in Doctor_Audit.
-- Delete a test doctor and verify the audit record.

USE Hospital_Cursor_Trigger_Lab;

DROP TRIGGER IF EXISTS trg_doctors_after_delete;

DELIMITER //

CREATE TRIGGER trg_doctors_after_delete
AFTER DELETE ON Doctors
FOR EACH ROW
BEGIN
    INSERT INTO Doctor_Audit (DoctorID, ActionType, OldFee, NewFee)
    VALUES (OLD.DoctorID, 'DELETE', OLD.ConsultationFee, NULL);
END //

DELIMITER ;

-- Test by deleting test doctor 207 and verifying Doctor_Audit:
DELETE FROM Doctors WHERE DoctorID = 207;

SELECT * FROM Doctor_Audit;

