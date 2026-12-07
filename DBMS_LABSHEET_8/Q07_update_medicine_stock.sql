-- Q7. Create a stored procedure update_medicine_stock(IN p_id, IN p_quantity) that increases
-- stock for the selected medicine. Execute it and verify the changed row.

USE Hospital_Functions_Lab;

DROP PROCEDURE IF EXISTS update_medicine_stock;

DELIMITER //

CREATE PROCEDURE update_medicine_stock(IN p_id INT, IN p_quantity INT)
BEGIN
    UPDATE Medicines
    SET Stock = Stock + p_quantity
    WHERE MedicineID = p_id;
END //

DELIMITER ;

-- Execute and verify the changed row (e.g., add 15 units to Azithromycin, ID 305):
CALL update_medicine_stock(305, 15);
SELECT * FROM Medicines WHERE MedicineID = 305;

