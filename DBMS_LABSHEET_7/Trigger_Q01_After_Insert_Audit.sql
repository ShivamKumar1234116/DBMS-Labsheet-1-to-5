-- Part E — Triggers: Question 1
-- Create an AFTER INSERT trigger on Doctors that records the new DoctorID, action type,
-- and new ConsultationFee in Doctor_Audit. Insert a test doctor and verify the audit table.

USE Hospital_Cursor_Trigger_Lab;

DROP TRIGGER IF EXISTS trg_doctors_after_insert;

DELIMITER //

CREATE TRIGGER trg_doctors_after_insert
AFTER INSERT ON Doctors
FOR EACH ROW
BEGIN
    INSERT INTO Doctor_Audit (DoctorID, ActionType, OldFee, NewFee)
    VALUES (NEW.DoctorID, 'INSERT', NULL, NEW.ConsultationFee);
END //

DELIMITER ;

-- Test by inserting a doctor and verifying Doctor_Audit:
INSERT INTO Doctors (DoctorID, DoctorName, Department, ConsultationFee, Status)
VALUES (207, 'Dr. Gaurav', 'Orthopedics', 1100.00, 'Active');

SELECT * FROM Doctor_Audit;

