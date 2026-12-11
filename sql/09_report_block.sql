-- ============================================================
-- Part (f): Enrollment reporting block
-- Run as USER1
-- ============================================================
SET SERVEROUTPUT ON SIZE UNLIMITED

DECLARE
    v_grade_txt   VARCHAR2(20);
    v_status_lbl  VARCHAR2(60);
    v_count       NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('================ ENROLLMENT REPORT ================');

    FOR rec IN (
        SELECT e.EnrollID,
               s.Name       AS StudentName,
               c.Title      AS CourseTitle,
               c.Department AS Department,
               e.EnrollDate,
               e.Grade,
               e.Status
        FROM   Enrollments e
        JOIN   Students    s ON s.StudentID = e.StudentID
        JOIN   Courses     c ON c.CourseID  = e.CourseID
        ORDER  BY e.EnrollID
    ) LOOP

        -- NULL grade => 'Not graded'
        IF rec.Grade IS NULL THEN
            v_grade_txt := 'Not graded';
        ELSE
            v_grade_txt := TO_CHAR(rec.Grade, 'FM990.00');
        END IF;

        -- Status label
        IF rec.Status = 'ENROLLED' THEN
            v_status_lbl := 'Currently enrolled';
        ELSIF rec.Status = 'COMPLETED' THEN
            v_status_lbl := 'Course completed';
        ELSIF rec.Status = 'DROPPED' THEN
            v_status_lbl := 'Enrollment dropped';
        ELSE
            v_status_lbl := 'Unknown status';
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'Enroll#' || rec.EnrollID ||
            ' | Student: '    || rec.StudentName ||
            ' | Course: '     || rec.CourseTitle ||
            ' | Dept: '       || rec.Department ||
            ' | Date: '       || TO_CHAR(rec.EnrollDate, 'YYYY-MM-DD') ||
            ' | Grade: '      || v_grade_txt ||
            ' | Status: '     || rec.Status || ' (' || v_status_lbl || ')'
        );

        v_count := v_count + 1;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('---------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Total records: ' || v_count);
END;
/
