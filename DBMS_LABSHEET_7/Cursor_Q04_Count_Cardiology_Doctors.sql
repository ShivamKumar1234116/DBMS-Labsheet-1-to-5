-- Part D — Cursors: Question 4
-- Create a cursor procedure with an OUT parameter to count doctors belonging to the Cardiology department.
-- Execute it and display the result.

USE Hospital_Cursor_Trigger_Lab;

DROP PROCEDURE IF EXISTS CountCardiologyDoctors;

DELIMITER //

CREATE PROCEDURE CountCardiologyDoctors(OUT p_cardio_count INT)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_dept VARCHAR(40);

    DECLARE cur_dept CURSOR FOR
        SELECT Department FROM Doctors;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    SET p_cardio_count = 0;

    OPEN cur_dept;

    read_loop: LOOP
        FETCH cur_dept INTO v_dept;
        IF done THEN
            LEAVE read_loop;
        END IF;

        IF v_dept = 'Cardiology' THEN
            SET p_cardio_count = p_cardio_count + 1;
        END IF;
    END LOOP;

    CLOSE cur_dept;
END //

DELIMITER ;

-- Execute and display the result:
CALL CountCardiologyDoctors(@cardio_count);
SELECT @cardio_count AS CardiologyDoctorCount;

