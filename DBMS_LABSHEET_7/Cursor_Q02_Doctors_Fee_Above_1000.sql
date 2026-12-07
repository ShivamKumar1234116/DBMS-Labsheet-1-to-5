-- Part D — Cursors: Question 2
-- Create a cursor procedure that displays doctors whose ConsultationFee is greater than 1000.
-- Test the procedure.

USE Hospital_Cursor_Trigger_Lab;

DROP PROCEDURE IF EXISTS DisplayDoctorsFeeAbove1000;

DELIMITER //

CREATE PROCEDURE DisplayDoctorsFeeAbove1000()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_id INT;
    DECLARE v_name VARCHAR(50);
    DECLARE v_dept VARCHAR(40);
    DECLARE v_fee DECIMAL(10,2);

    DECLARE cur_high_fee CURSOR FOR
        SELECT DoctorID, DoctorName, Department, ConsultationFee
        FROM Doctors
        WHERE ConsultationFee > 1000;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    DROP TEMPORARY TABLE IF EXISTS temp_high_fee_doctors;
    CREATE TEMPORARY TABLE temp_high_fee_doctors (
        DoctorID INT,
        DoctorName VARCHAR(50),
        Department VARCHAR(40),
        ConsultationFee DECIMAL(10,2)
    );

    OPEN cur_high_fee;

    read_loop: LOOP
        FETCH cur_high_fee INTO v_id, v_name, v_dept, v_fee;
        IF done THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO temp_high_fee_doctors VALUES (v_id, v_name, v_dept, v_fee);
    END LOOP;

    CLOSE cur_high_fee;

    SELECT * FROM temp_high_fee_doctors;
    DROP TEMPORARY TABLE IF EXISTS temp_high_fee_doctors;
END //

DELIMITER ;

-- Test the procedure:
CALL DisplayDoctorsFeeAbove1000();

