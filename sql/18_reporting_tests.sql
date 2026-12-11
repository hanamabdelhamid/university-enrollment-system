-- ============================================================
-- Tests for Part (f) and Part (h)   -- Member 5
-- Run as USER1 AFTER: tables, data (Courses/Students/Enrollments),
-- then 16_reporting_block.sql and 17_views.sql
-- ============================================================
SET SERVEROUTPUT ON SIZE UNLIMITED
SET LINESIZE 220
SET PAGESIZE 100
COL StudentName FORMAT A20
COL CourseTitle FORMAT A25
COL Department  FORMAT A22

-- ------------------------------------------------------------
-- Test 1: data covers several statuses and NULL grades
-- (needed so the IF/ELSIF shows 2+ branches and 'Not graded')
-- ------------------------------------------------------------
SELECT Status, COUNT(*) AS Cnt,
       SUM(CASE WHEN Grade IS NULL THEN 1 ELSE 0 END) AS Null_Grades
FROM   Enrollments
GROUP  BY Status;

-- ------------------------------------------------------------
-- Test 2: Reporting block (Part f)
-- Run 16_reporting_block.sql now and take a screenshot.
-- Expected with the current data:
--   COMPLETED  -> 'Course completed'    (grades 90, 85)
--   ENROLLED   -> 'Currently enrolled'  (Grade shown as 'Not graded')
--   DROPPED    -> 'Enrollment dropped'  (grade 70)
-- ------------------------------------------------------------
-- @16_reporting_block.sql

-- ------------------------------------------------------------
-- Test 3: View 1 (Part h)
-- Expected: 5 rows, with StudentName, CourseTitle, Department, Credits
-- ------------------------------------------------------------
SELECT * FROM V_Enrollments_DETAILS ORDER BY EnrollID;

-- ------------------------------------------------------------
-- Test 4: View 2 (Part h)
-- DROPPED rows are excluded; AVG ignores NULL grades.
-- Expected with the current data:
--   Computer Science     -> 3 enrollments, avg 87.5
--   Information Systems  -> 1 enrollment,  avg empty (no grades yet)
-- ------------------------------------------------------------
SELECT * FROM V_Enrollments_SUMMARY ORDER BY Department;
