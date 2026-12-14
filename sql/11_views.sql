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


CREATE OR REPLACE VIEW V_Enrollments_SUMMARY AS
SELECT c.Department,
       COUNT(e.EnrollID)     AS TotalEnrollments,
       ROUND(AVG(e.Grade),2) AS AvgGrade
FROM   Enrollments e
JOIN   Courses     c ON c.CourseID = e.CourseID
WHERE  e.Status <> 'DROPPED'
GROUP  BY c.Department;








SELECT *
FROM V_Enrollments_DETAILS
ORDER BY EnrollID;

SELECT *
FROM V_Enrollments_SUMMARY
ORDER BY Department;