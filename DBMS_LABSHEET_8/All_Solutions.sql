-- ============================================================
-- Database Technologies Lab Sheet — 8 (MCA105P)
-- Topics: Functions and Stored Procedures — Complete Script
-- ============================================================

-- ============================================================
-- Lab Database and Dataset: Hospital_Functions_Lab
-- ============================================================
DROP DATABASE IF EXISTS Hospital_Functions_Lab;
CREATE DATABASE Hospital_Functions_Lab;
USE Hospital_Functions_Lab;

CREATE TABLE Patients(
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    WeightKg DECIMAL(5,2),
    ConsultationFee DECIMAL(10,2)
);

CREATE TABLE Medicines(
    MedicineID INT PRIMARY KEY,
    MedicineName VARCHAR(50),
    UnitPrice DECIMAL(10,2),
    Stock INT
);

INSERT INTO Patients VALUES
(201, 'Asha', 24, 'F', 55.5, 600),
(202, 'Rohan', 35, 'M', 72.0, 800),
(203, 'Meera', 29, 'F', 61.5, 700),
(204, 'Vivek', 46, 'M', 85.0, 1000),
(205, 'Nitin', 17, 'M', 58.0, 500),
(206, 'Kavya', 52, 'F', 68.0, 900);

INSERT INTO Medicines VALUES
(301, 'Paracetamol', 25, 100),
(302, 'Amoxicillin', 80, 50),
(303, 'Cetirizine', 35, 75),
(304, 'Omeprazole', 60, 40),
(305, 'Azithromycin', 120, 25);

SELECT * FROM Patients;
SELECT * FROM Medicines;

-- ============================================================
-- Part B — 10 Practical Questions
-- ============================================================

-- Q1. calculate_bmi(weight_kg, height_m)
DROP FUNCTION IF EXISTS calculate_bmi;
DELIMITER //
CREATE FUNCTION calculate_bmi(weight_kg DECIMAL(5,2), height_m DECIMAL(4,2))
RETURNS DECIMAL(5,2)
DETERMINISTIC
BEGIN
    IF height_m IS NULL OR height_m <= 0 OR weight_kg IS NULL THEN
        RETURN NULL;
    END IF;
    RETURN ROUND(weight_kg / (height_m * height_m), 2);
END //
DELIMITER ;
SELECT calculate_bmi(55.5, 1.65) AS BMI_Asha, calculate_bmi(72.0, 1.75) AS BMI_Rohan;

-- Q2. age_category(age)
DROP FUNCTION IF EXISTS age_category;
DELIMITER //
CREATE FUNCTION age_category(age INT)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    IF age < 18 THEN
        RETURN 'Child';
    ELSEIF age < 60 THEN
        RETURN 'Adult';
    ELSE
        RETURN 'Senior';
    END IF;
END //
DELIMITER ;
SELECT PatientID, PatientName, Age, age_category(Age) AS AgeCategory FROM Patients;
SELECT age_category(65) AS SampleSeniorCategory;

-- Q3. consultation_with_tax(fee, tax_percent)
DROP FUNCTION IF EXISTS consultation_with_tax;
DELIMITER //
CREATE FUNCTION consultation_with_tax(fee DECIMAL(10,2), tax_percent DECIMAL(5,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN ROUND(fee + (fee * tax_percent / 100), 2);
END //
DELIMITER ;
SELECT PatientID, PatientName, ConsultationFee AS OriginalFee, consultation_with_tax(ConsultationFee, 18) AS FeeWithTax FROM Patients;

-- Q4. medicine_stock_value(unit_price, stock)
DROP FUNCTION IF EXISTS medicine_stock_value;
DELIMITER //
CREATE FUNCTION medicine_stock_value(unit_price DECIMAL(10,2), stock INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    RETURN ROUND(unit_price * stock, 2);
END //
DELIMITER ;
SELECT MedicineID, MedicineName, UnitPrice, Stock, medicine_stock_value(UnitPrice, Stock) AS StockValue FROM Medicines;

-- Q5. patient_by_gender(IN p_gender)
DROP PROCEDURE IF EXISTS patient_by_gender;
DELIMITER //
CREATE PROCEDURE patient_by_gender(IN p_gender VARCHAR(10))
BEGIN
    SELECT * FROM Patients WHERE Gender = p_gender;
END //
DELIMITER ;
CALL patient_by_gender('F');
CALL patient_by_gender('M');

-- Q6. patients_above_age(IN p_age)
DROP PROCEDURE IF EXISTS patients_above_age;
DELIMITER //
CREATE PROCEDURE patients_above_age(IN p_age INT)
BEGIN
    SELECT * FROM Patients WHERE Age > p_age;
END //
DELIMITER ;
CALL patients_above_age(30);
CALL patients_above_age(45);

-- Q7. update_medicine_stock(IN p_id, IN p_quantity)
DROP PROCEDURE IF EXISTS update_medicine_stock;
DELIMITER //
CREATE PROCEDURE update_medicine_stock(IN p_id INT, IN p_quantity INT)
BEGIN
    UPDATE Medicines
    SET Stock = Stock + p_quantity
    WHERE MedicineID = p_id;
END //
DELIMITER ;
CALL update_medicine_stock(305, 15);
SELECT * FROM Medicines WHERE MedicineID = 305;

-- Q8. medicine_count(OUT p_count)
DROP PROCEDURE IF EXISTS medicine_count;
DELIMITER //
CREATE PROCEDURE medicine_count(OUT p_count INT)
BEGIN
    SELECT COUNT(*) INTO p_count FROM Medicines;
END //
DELIMITER ;
CALL medicine_count(@total_medicines);
SELECT @total_medicines AS TotalMedicines;

-- Q9. patient_report()
DROP PROCEDURE IF EXISTS patient_report;
DELIMITER //
CREATE PROCEDURE patient_report()
BEGIN
    SELECT
        PatientID,
        PatientName,
        Age,
        calculate_bmi(WeightKg, 1.65) AS BMI_At_1_65m,
        age_category(Age) AS AgeCategory
    FROM Patients;
END //
DELIMITER ;
CALL patient_report();

-- Q10. medicine_report()
DROP PROCEDURE IF EXISTS medicine_report;
DELIMITER //
CREATE PROCEDURE medicine_report()
BEGIN
    SELECT
        MedicineID,
        MedicineName,
        UnitPrice,
        Stock,
        medicine_stock_value(UnitPrice, Stock) AS StockValue,
        CASE
            WHEN Stock >= 75 THEN 'In Stock (High)'
            WHEN Stock >= 40 THEN 'Adequate Stock'
            ELSE 'Low Stock - Reorder'
        END AS StockStatus
    FROM Medicines;
END //
DELIMITER ;
CALL medicine_report();

-- Optional: Verify routine definitions
SHOW CREATE FUNCTION calculate_bmi;
SHOW CREATE PROCEDURE patient_report;

