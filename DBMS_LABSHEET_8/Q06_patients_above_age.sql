-- Q6. Create a stored procedure patients_above_age(IN p_age) that displays patients
-- older than the supplied age. Test it with at least two different ages.

USE Hospital_Functions_Lab;

DROP PROCEDURE IF EXISTS patients_above_age;

DELIMITER //

CREATE PROCEDURE patients_above_age(IN p_age INT)
BEGIN
    SELECT *
    FROM Patients
    WHERE Age > p_age;
END //

DELIMITER ;

-- Test with two different ages:
CALL patients_above_age(30);
CALL patients_above_age(45);

