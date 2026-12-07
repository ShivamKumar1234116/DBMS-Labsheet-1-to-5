-- Q8. Create a stored procedure medicine_count(OUT p_count) that returns the total number
-- of medicines. Call it using a session variable and display the result.

USE Hospital_Functions_Lab;

DROP PROCEDURE IF EXISTS medicine_count;

DELIMITER //

CREATE PROCEDURE medicine_count(OUT p_count INT)
BEGIN
    SELECT COUNT(*)
    INTO p_count
    FROM Medicines;
END //

DELIMITER ;

-- Call using a session variable and display the result:
CALL medicine_count(@total_medicines);
SELECT @total_medicines AS TotalMedicines;

