-- Part D — Cursors: Question 6
-- Create a cursor procedure that increases the ConsultationFee of all Pediatrics doctors by 10%.
-- Execute it and verify the Doctors table.

USE Hospital_Cursor_Trigger_Lab;

DROP PROCEDURE IF EXISTS IncreasePediatricsFee;

DELIMITER //

CREATE PROCEDURE IncreasePediatricsFee()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_id INT;
    DECLARE v_fee DECIMAL(10,2);

    DECLARE cur_pediatrics CURSOR FOR
        SELECT DoctorID, ConsultationFee
        FROM Doctors
        WHERE Department = 'Pediatrics';

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    OPEN cur_pediatrics;

    read_loop: LOOP
        FETCH cur_pediatrics INTO v_id, v_fee;
        IF done THEN
            LEAVE read_loop;
        END IF;

        UPDATE Doctors
        SET ConsultationFee = ROUND(v_fee * 1.10, 2)
        WHERE DoctorID = v_id;
    END LOOP;

    CLOSE cur_pediatrics;
END //

DELIMITER ;

-- Execute and verify the Doctors table:
CALL IncreasePediatricsFee();
SELECT * FROM Doctors WHERE Department = 'Pediatrics';

