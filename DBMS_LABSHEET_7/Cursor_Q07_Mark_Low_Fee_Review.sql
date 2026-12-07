-- Part D — Cursors: Question 7
-- Create a cursor procedure that changes Status to 'Review' for doctors whose ConsultationFee is below 1000.
-- Verify the affected rows.

USE Hospital_Cursor_Trigger_Lab;

DROP PROCEDURE IF EXISTS MarkLowFeeDoctorsForReview;

DELIMITER //

CREATE PROCEDURE MarkLowFeeDoctorsForReview()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_id INT;
    DECLARE v_fee DECIMAL(10,2);

    DECLARE cur_low_fee CURSOR FOR
        SELECT DoctorID, ConsultationFee
        FROM Doctors
        WHERE ConsultationFee < 1000;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    OPEN cur_low_fee;

    read_loop: LOOP
        FETCH cur_low_fee INTO v_id, v_fee;
        IF done THEN
            LEAVE read_loop;
        END IF;

        UPDATE Doctors
        SET Status = 'Review'
        WHERE DoctorID = v_id;
    END LOOP;

    CLOSE cur_low_fee;
END //

DELIMITER ;

-- Execute and verify affected rows:
CALL MarkLowFeeDoctorsForReview();
SELECT * FROM Doctors WHERE Status = 'Review';

