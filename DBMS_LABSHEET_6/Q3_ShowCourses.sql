-- Q3. Display all courses
-- Create ShowCourses to display all courses.

USE CollegeDB;

DROP PROCEDURE IF EXISTS ShowCourses;

DELIMITER //

CREATE PROCEDURE ShowCourses()
BEGIN
    SELECT * FROM Course;
END //

DELIMITER ;

-- Execute procedure:
CALL ShowCourses();

-- Expected Output: All 5 rows from the Course table.

