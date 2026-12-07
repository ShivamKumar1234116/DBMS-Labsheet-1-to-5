-- Part D — Cursors: Question 1
-- Create a stored procedure using a cursor to display DoctorID and DoctorName for every doctor.
-- Execute it and verify all six doctors are processed.

USE Hospital_Cursor_Trigger_Lab;

DROP PROCEDURE IF EXISTS DisplayAllDoctors;

DELIMITER //

CREATE PROCEDURE DisplayAllDoctors()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_id INT;
    DECLARE v_name VARCHAR(50);

    DECLARE cur_doctors CURSOR FOR
        SELECT DoctorID, DoctorName FROM Doctors;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    DROP TEMPORARY TABLE IF EXISTS temp_doctor_list;
    CREATE TEMPORARY TABLE temp_doctor_list (
        DoctorID INT,
        DoctorName VARCHAR(50)
    );

    OPEN cur_doctors;

    read_loop: LOOP
        FETCH cur_doctors INTO v_id, v_name;
        IF done THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO temp_doctor_list VALUES (v_id, v_name);
    END LOOP;

    CLOSE cur_doctors;

    SELECT * FROM temp_doctor_list;
    DROP TEMPORARY TABLE IF EXISTS temp_doctor_list;
END //

DELIMITER ;

-- Execute and verify:
CALL DisplayAllDoctors();

