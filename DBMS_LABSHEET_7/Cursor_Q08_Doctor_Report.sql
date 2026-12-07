-- Part D — Cursors: Question 8
-- Create a cursor-based doctor report that processes rows ordered by Department and DoctorName
-- and displays DoctorName, Department, and ConsultationFee.

USE Hospital_Cursor_Trigger_Lab;

DROP PROCEDURE IF EXISTS DoctorReportByDepartment;

DELIMITER //

CREATE PROCEDURE DoctorReportByDepartment()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_name VARCHAR(50);
    DECLARE v_dept VARCHAR(40);
    DECLARE v_fee DECIMAL(10,2);

    DECLARE cur_report CURSOR FOR
        SELECT DoctorName, Department, ConsultationFee
        FROM Doctors
        ORDER BY Department ASC, DoctorName ASC;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = TRUE;

    DROP TEMPORARY TABLE IF EXISTS temp_doctor_report;
    CREATE TEMPORARY TABLE temp_doctor_report (
        DoctorName VARCHAR(50),
        Department VARCHAR(40),
        ConsultationFee DECIMAL(10,2)
    );

    OPEN cur_report;

    read_loop: LOOP
        FETCH cur_report INTO v_name, v_dept, v_fee;
        IF done THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO temp_doctor_report VALUES (v_name, v_dept, v_fee);
    END LOOP;

    CLOSE cur_report;

    SELECT * FROM temp_doctor_report;
    DROP TEMPORARY TABLE IF EXISTS temp_doctor_report;
END //

DELIMITER ;

-- Execute and view report:
CALL DoctorReportByDepartment();

