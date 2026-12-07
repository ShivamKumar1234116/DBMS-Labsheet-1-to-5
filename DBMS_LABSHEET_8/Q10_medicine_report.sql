-- Q10. Create a stored procedure medicine_report() that displays MedicineID, MedicineName,
-- UnitPrice, Stock, stock value using your medicine_stock_value function, and a readable
-- stock status. Execute and record the complete report.
-- Note: Ensure medicine_stock_value() (Q4) is created first.

USE Hospital_Functions_Lab;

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

-- Execute and record the complete report:
CALL medicine_report();

