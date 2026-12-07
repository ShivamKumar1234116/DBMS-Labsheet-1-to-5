-- Part E — Triggers: Question 8
-- Create a BEFORE UPDATE trigger that normalizes a Status value of 'active' to 'Active'.
-- Test it by updating a doctor.

USE Hospital_Cursor_Trigger_Lab;

DROP TRIGGER IF EXISTS trg_doctors_before_update_normalize_status;

DELIMITER //

CREATE TRIGGER trg_doctors_before_update_normalize_status
BEFORE UPDATE ON Doctors
FOR EACH ROW
BEGIN
    IF LOWER(TRIM(NEW.Status)) = 'active' THEN
        SET NEW.Status = 'Active';
    END IF;
END //

DELIMITER ;

-- Test by updating a doctor with lowercase 'active' and verifying exact casing:
UPDATE Doctors
SET Status = 'active'
WHERE DoctorID = 202;

SELECT DoctorID, DoctorName, Status, CAST(Status AS BINARY) AS ExactStatus
FROM Doctors
WHERE DoctorID = 202;

