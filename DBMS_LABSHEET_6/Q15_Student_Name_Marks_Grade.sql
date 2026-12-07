-- Q15. Display student name, marks and grade
-- Use StudentGrade() to display StudentName, Marks and Grade for every student.
-- Note: Ensure StudentGrade() from Q12 is already created.

USE CollegeDB;

SELECT
    StudentName,
    Marks,
    StudentGrade(Marks) AS Grade
FROM Student;

-- Expected Output:
-- +-------------+-------+-------+
-- | StudentName | Marks | Grade |
-- +-------------+-------+-------+
-- | Amit        | 85.50 | B     |
-- | Priya       | 92.00 | A     |
-- | Rahul       | 76.50 | B     |
-- | Neha        | 88.00 | B     |
-- | Arjun       | 69.50 | C     |
-- | Sneha       | 95.00 | A     |
-- | Rohit       | 72.00 | C     |
-- | Pooja       | 81.00 | B     |
-- +-------------+-------+-------+

