-- Part D — Cursors: Question 9
-- Create a cursor procedure with an OUT parameter to count all doctors whose Status is 'Active'.
-- Execute it and display the count.

USE Hospital_Cursor_Trigger_Lab;

DROP PROCEDURE IF EXISTS CountActiveDoctors;

DELIMITER //

CREATE PROCEDURE CountActiveDoctors(OUT p_active_count INT)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_status VARCHAR(20);

    DECLARE cur_status CURSOR FOR
        SELECT Status FROM Doctors;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    SET p_active_count = 0;

    OPEN cur_status;

    read_loop: LOOP
        FETCH cur_status INTO v_status;
        IF done THEN
            LEAVE read_loop;
        END IF;

        IF v_status = 'Active' THEN
            SET p_active_count = p_active_count + 1;
        END IF;
    END LOOP;

    CLOSE cur_status;
END //

DELIMITER ;

-- Execute and display the count:
CALL CountActiveDoctors(@active_count);
SELECT @active_count AS ActiveDoctorsCount;

