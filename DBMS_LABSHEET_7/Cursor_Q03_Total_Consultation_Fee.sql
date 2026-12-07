-- Part D — Cursors: Question 3
-- Create a cursor procedure with an OUT parameter to calculate the total ConsultationFee of all doctors.
-- Call it and display the OUT value.

USE Hospital_Cursor_Trigger_Lab;

DROP PROCEDURE IF EXISTS GetTotalConsultationFee;

DELIMITER //

CREATE PROCEDURE GetTotalConsultationFee(OUT p_total_fee DECIMAL(10,2))
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_fee DECIMAL(10,2);

    DECLARE cur_fees CURSOR FOR
        SELECT ConsultationFee FROM Doctors;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    SET p_total_fee = 0.00;

    OPEN cur_fees;

    read_loop: LOOP
        FETCH cur_fees INTO v_fee;
        IF done THEN
            LEAVE read_loop;
        END IF;

        SET p_total_fee = p_total_fee + IFNULL(v_fee, 0);
    END LOOP;

    CLOSE cur_fees;
END //

DELIMITER ;

-- Call and display the OUT value:
CALL GetTotalConsultationFee(@total_fee);
SELECT @total_fee AS TotalConsultationFee;

