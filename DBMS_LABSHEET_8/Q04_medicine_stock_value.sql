-- Q4. Create a function medicine_stock_value(unit_price, stock) that returns UnitPrice * Stock.
-- Display the stock value for every medicine.

USE Hospital_Functions_Lab;

DROP FUNCTION IF EXISTS medicine_stock_value;

DELIMITER //

CREATE FUNCTION medicine_stock_value(unit_price DECIMAL(10,2), stock INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    RETURN ROUND(unit_price * stock, 2);
END //

DELIMITER ;

-- Display stock value for every medicine:
SELECT
    MedicineID,
    MedicineName,
    UnitPrice,
    Stock,
    medicine_stock_value(UnitPrice, Stock) AS StockValue
FROM Medicines;

