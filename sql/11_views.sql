-- ============================================================
-- Part (h): Views
-- Run as USER1
-- ============================================================

-- View 1: enrollment details
CREATE OR REPLACE VIEW V_Enrollments_DETAILS AS
SELECT e.EnrollID,
       e.EnrollDate,
       e.Grade,
       e.Status,
       s.StudentID,
       s.Name       AS StudentName,
       c.CourseID,
       c.Title      AS CourseTitle,
       c.Department,
       c.Credits
FROM   Enrollments e
JOIN   Students    s ON s.StudentID = e.StudentID
JOIN   Courses     c ON c.CourseID  = e.CourseID;

-- View 2: number of enrollments and average grade per department
-- (DROPPED enrollments are ignored; AVG ignores NULL grades automatically)
CREATE OR REPLACE VIEW V_Enrollments_SUMMARY AS
SELECT c.Department,
       COUNT(e.EnrollID)     AS TotalEnrollments,
       ROUND(AVG(e.Grade),2) AS AvgGrade
FROM   Enrollments e
JOIN   Courses     c ON c.CourseID = e.CourseID
WHERE  e.Status <> 'DROPPED'
GROUP  BY c.Department;
