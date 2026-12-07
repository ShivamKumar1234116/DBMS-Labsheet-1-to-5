-- Part D — Cursors: Question 5
-- Create a cursor procedure to calculate the average ConsultationFee of all doctors.
-- Handle the case where no rows are available.

USE Hospital_Cursor_Trigger_Lab;

DROP PROCEDURE IF EXISTS CalculateAverageConsultationFee;

DELIMITER //

CREATE PROCEDURE CalculateAverageConsultationFee()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_fee DECIMAL(10,2);
    DECLARE v_sum DECIMAL(12,2) DEFAULT 0.00;
    DECLARE v_count INT DEFAULT 0;

    DECLARE cur_fees CURSOR FOR
        SELECT ConsultationFee FROM Doctors;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    OPEN cur_fees;

    read_loop: LOOP
        FETCH cur_fees INTO v_fee;
        IF done THEN
            LEAVE read_loop;
        END IF;

        IF v_fee IS NOT NULL THEN
            SET v_sum = v_sum + v_fee;
            SET v_count = v_count + 1;
        END IF;
    END LOOP;

    CLOSE cur_fees;

    IF v_count = 0 THEN
        SELECT 0.00 AS AverageConsultationFee, 'No doctor rows available' AS Note;
    ELSE
        SELECT ROUND(v_sum / v_count, 2) AS AverageConsultationFee, v_count AS TotalDoctors;
    END IF;
END //

DELIMITER ;

-- Execute and verify:
CALL CalculateAverageConsultationFee();

