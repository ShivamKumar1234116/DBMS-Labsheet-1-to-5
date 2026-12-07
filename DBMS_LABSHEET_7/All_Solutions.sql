-- ============================================================
-- Database Technologies Lab Sheet — 7 (MCA105P)
-- Cursors & Triggers — Complete Runnable Script
-- ============================================================

-- ============================================================
-- Part C — Lab Database and Dataset
-- ============================================================
DROP DATABASE IF EXISTS Hospital_Cursor_Trigger_Lab;
CREATE DATABASE Hospital_Cursor_Trigger_Lab;
USE Hospital_Cursor_Trigger_Lab;

CREATE TABLE Doctors(
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(50),
    Department VARCHAR(40),
    ConsultationFee DECIMAL(10,2),
    Status VARCHAR(20)
);

CREATE TABLE Doctor_Audit(
    AuditID INT AUTO_INCREMENT PRIMARY KEY,
    DoctorID INT,
    ActionType VARCHAR(30),
    OldFee DECIMAL(10,2),
    NewFee DECIMAL(10,2),
    ActionTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Fee_Log(
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    DoctorID INT,
    DoctorName VARCHAR(50),
    OldFee DECIMAL(10,2),
    NewFee DECIMAL(10,2),
    ChangedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Doctors VALUES
(201, 'Dr. Anil', 'Cardiology', 1200, 'Active'),
(202, 'Dr. Beena', 'Pediatrics', 900, 'Active'),
(203, 'Dr. Chirag', 'Neurology', 1500, 'Active'),
(204, 'Dr. Divya', 'Dermatology', 1000, 'Active'),
(205, 'Dr. Eshan', 'Cardiology', 1300, 'Active'),
(206, 'Dr. Farah', 'Pediatrics', 850, 'Active');

SELECT * FROM Doctors;
SELECT * FROM Doctor_Audit;
SELECT * FROM Fee_Log;

-- ============================================================
-- Part D — Cursors: 10 Lab Questions
-- ============================================================

-- Cursor Q1: Display DoctorID and DoctorName for every doctor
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
CALL DisplayAllDoctors();

-- Cursor Q2: Display doctors with ConsultationFee > 1000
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
CALL DisplayDoctorsFeeAbove1000();

-- Cursor Q3: OUT parameter for total ConsultationFee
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
CALL GetTotalConsultationFee(@total_fee);
SELECT @total_fee AS TotalConsultationFee;

-- Cursor Q4: OUT parameter to count Cardiology doctors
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
CALL CountCardiologyDoctors(@cardio_count);
SELECT @cardio_count AS CardiologyDoctorCount;

-- Cursor Q5: Calculate average ConsultationFee (handles empty table)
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
CALL CalculateAverageConsultationFee();

-- Cursor Q6: Increase ConsultationFee of Pediatrics doctors by 10%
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
CALL IncreasePediatricsFee();
SELECT * FROM Doctors WHERE Department = 'Pediatrics';

-- Cursor Q7: Change Status to 'Review' for ConsultationFee < 1000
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
CALL MarkLowFeeDoctorsForReview();
SELECT * FROM Doctors WHERE Status = 'Review';

-- Cursor Q8: Doctor report ordered by Department and DoctorName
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
CALL DoctorReportByDepartment();

-- Cursor Q9: OUT parameter to count Active doctors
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
CALL CountActiveDoctors(@active_count);
SELECT @active_count AS ActiveDoctorsCount;

-- Cursor Q10: 5% fee increase for ConsultationFee >= 1200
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
CALL IncreaseFeeAbove1200();
SELECT * FROM Doctors;

-- ============================================================
-- Part E — Triggers: 10 Lab Questions
-- ============================================================

-- Trigger Q1: AFTER INSERT -> Doctor_Audit
DROP TRIGGER IF EXISTS trg_doctors_after_insert;
DELIMITER //
CREATE TRIGGER trg_doctors_after_insert
AFTER INSERT ON Doctors
FOR EACH ROW
BEGIN
    INSERT INTO Doctor_Audit (DoctorID, ActionType, OldFee, NewFee)
    VALUES (NEW.DoctorID, 'INSERT', NULL, NEW.ConsultationFee);
END //
DELIMITER ;

-- Trigger Q2: AFTER UPDATE (Fee Change) -> Doctor_Audit
DROP TRIGGER IF EXISTS trg_doctors_after_update_fee;
DELIMITER //
CREATE TRIGGER trg_doctors_after_update_fee
AFTER UPDATE ON Doctors
FOR EACH ROW
BEGIN
    IF NOT (OLD.ConsultationFee <=> NEW.ConsultationFee) THEN
        INSERT INTO Doctor_Audit (DoctorID, ActionType, OldFee, NewFee)
        VALUES (NEW.DoctorID, 'FEE_UPDATE', OLD.ConsultationFee, NEW.ConsultationFee);
    END IF;
END //
DELIMITER ;

-- Trigger Q3: BEFORE INSERT -> Uppercase DoctorName
DROP TRIGGER IF EXISTS trg_doctors_before_insert_upper_name;
DELIMITER //
CREATE TRIGGER trg_doctors_before_insert_upper_name
BEFORE INSERT ON Doctors
FOR EACH ROW
BEGIN
    SET NEW.DoctorName = UPPER(NEW.DoctorName);
END //
DELIMITER ;

-- Trigger Q4: BEFORE INSERT -> Prevent negative ConsultationFee
DROP TRIGGER IF EXISTS trg_doctors_before_insert_no_negative_fee;
DELIMITER //
CREATE TRIGGER trg_doctors_before_insert_no_negative_fee
BEFORE INSERT ON Doctors
FOR EACH ROW
BEGIN
    IF NEW.ConsultationFee < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: ConsultationFee cannot be negative when inserting a doctor.';
    END IF;
END //
DELIMITER ;

-- Trigger Q5: AFTER DELETE -> Doctor_Audit
DROP TRIGGER IF EXISTS trg_doctors_after_delete;
DELIMITER //
CREATE TRIGGER trg_doctors_after_delete
AFTER DELETE ON Doctors
FOR EACH ROW
BEGIN
    INSERT INTO Doctor_Audit (DoctorID, ActionType, OldFee, NewFee)
    VALUES (OLD.DoctorID, 'DELETE', OLD.ConsultationFee, NULL);
END //
DELIMITER ;

-- Trigger Q6: AFTER UPDATE -> Fee_Log
DROP TRIGGER IF EXISTS trg_doctors_after_update_fee_log;
DELIMITER //
CREATE TRIGGER trg_doctors_after_update_fee_log
AFTER UPDATE ON Doctors
FOR EACH ROW
BEGIN
    IF NOT (OLD.ConsultationFee <=> NEW.ConsultationFee) THEN
        INSERT INTO Fee_Log (DoctorID, DoctorName, OldFee, NewFee)
        VALUES (NEW.DoctorID, NEW.DoctorName, OLD.ConsultationFee, NEW.ConsultationFee);
    END IF;
END //
DELIMITER ;

-- Trigger Q7: BEFORE UPDATE -> Prevent negative ConsultationFee
DROP TRIGGER IF EXISTS trg_doctors_before_update_no_negative_fee;
DELIMITER //
CREATE TRIGGER trg_doctors_before_update_no_negative_fee
BEFORE UPDATE ON Doctors
FOR EACH ROW
BEGIN
    IF NEW.ConsultationFee < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: ConsultationFee cannot be updated to a negative value.';
    END IF;
END //
DELIMITER ;

-- Trigger Q8: BEFORE UPDATE -> Normalize Status 'active' to 'Active'
DROP TRIGGER IF EXISTS trg_doctors_before_update_normalize_status;
DELIMITER //
CREATE TRIGGER trg_doctors_before_update_normalize_status
BEFORE UPDATE ON Doctors
FOR EACH ROW
BEGIN
    IF LOWER(TRIM(NEW.Status)) = 'active' THEN
        SET NEW.Status = 'Active';
    END IF;
END //
DELIMITER ;

-- Trigger Q9: AFTER UPDATE (Department Change) -> Doctor_Audit
DROP TRIGGER IF EXISTS trg_doctors_after_update_dept_audit;
DELIMITER //
CREATE TRIGGER trg_doctors_after_update_dept_audit
AFTER UPDATE ON Doctors
FOR EACH ROW
BEGIN
    IF NOT (OLD.Department <=> NEW.Department) THEN
        INSERT INTO Doctor_Audit (DoctorID, ActionType, OldFee, NewFee)
        VALUES (NEW.DoctorID, 'DEPARTMENT_CHANGE', OLD.ConsultationFee, NEW.ConsultationFee);
    END IF;
END //
DELIMITER ;

-- Trigger Q10: Custom Rule (AFTER UPDATE Status Change -> Doctor_Audit)
DROP TRIGGER IF EXISTS trg_doctors_after_update_status_audit;
DELIMITER //
CREATE TRIGGER trg_doctors_after_update_status_audit
AFTER UPDATE ON Doctors
FOR EACH ROW
BEGIN
    IF NOT (OLD.Status <=> NEW.Status) THEN
        INSERT INTO Doctor_Audit (DoctorID, ActionType, OldFee, NewFee)
        VALUES (NEW.DoctorID, 'STATUS_CHANGE', OLD.ConsultationFee, NEW.ConsultationFee);
    END IF;
END //
DELIMITER ;

-- ============================================================
-- Trigger Verification Tests
-- ============================================================
SHOW TRIGGERS;

-- Test Q1 & Q3 (AFTER INSERT + BEFORE INSERT uppercase):
INSERT INTO Doctors VALUES (207, 'dr. gaurav', 'Orthopedics', 1100.00, 'Active');
SELECT * FROM Doctors WHERE DoctorID = 207;

-- Test Q2 & Q6 (AFTER UPDATE fee -> Doctor_Audit & Fee_Log):
UPDATE Doctors SET ConsultationFee = 1350.00 WHERE DoctorID = 201;

-- Test Q8 (BEFORE UPDATE normalize Status 'active' -> 'Active'):
UPDATE Doctors SET Status = 'active' WHERE DoctorID = 202;
SELECT DoctorID, DoctorName, Status, CAST(Status AS BINARY) AS ExactStatus FROM Doctors WHERE DoctorID = 202;

-- Test Q9 (AFTER UPDATE Department change -> Doctor_Audit):
UPDATE Doctors SET Department = 'Neurology' WHERE DoctorID = 204;

-- Test Q10 (AFTER UPDATE Status change -> Doctor_Audit):
UPDATE Doctors SET Status = 'On Leave' WHERE DoctorID = 203;

-- Test Q5 (AFTER DELETE -> Doctor_Audit):
DELETE FROM Doctors WHERE DoctorID = 207;

-- Negative-fee validation tests (Uncomment individually to verify SQLSTATE '45000' error):
-- INSERT INTO Doctors VALUES (209, 'Dr. Invalid', 'Cardiology', -500.00, 'Active');
-- UPDATE Doctors SET ConsultationFee = -100.00 WHERE DoctorID = 201;

-- Final Audit & Log Verification:
SELECT * FROM Doctors;
SELECT * FROM Doctor_Audit;
SELECT * FROM Fee_Log;

