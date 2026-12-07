-- Part D — Cursors: Question 10
-- Create a cursor procedure that gives a 5% fee increase to every doctor whose ConsultationFee is at least 1200.
-- Execute it and verify the updated fees.

USE Hospital_Cursor_Trigger_Lab;

DROP PROCEDURE IF EXISTS IncreaseFeeAbove1200;

DELIMITER //

CREATE PROCEDURE IncreaseFeeAbove1200()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_id INT;
    DECLARE v_fee DECIMAL(10,2);

    DECLARE cur_doctors CURSOR FOR
        SELECT DoctorID, ConsultationFee
        FROM Doctors
        WHERE ConsultationFee >= 1200;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    OPEN cur_doctors;

    read_loop: LOOP
        FETCH cur_doctors INTO v_id, v_fee;
        IF done THEN
            LEAVE read_loop;
        END IF;

        UPDATE Doctors
        SET ConsultationFee = ROUND(v_fee * 1.05, 2)
        WHERE DoctorID = v_id;
    END LOOP;

    CLOSE cur_doctors;
END //

DELIMITER ;

-- Execute and verify the updated fees:
CALL IncreaseFeeAbove1200();
SELECT * FROM Doctors;

