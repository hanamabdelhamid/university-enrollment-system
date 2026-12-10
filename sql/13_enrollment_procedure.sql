
CREATE OR REPLACE PROCEDURE ENROLL_STUDENT (
    p_course_id  IN NUMBER,
    p_student_id IN NUMBER
)
IS
    v_capacity       COURSES.Capacity%TYPE;
    v_student_exists NUMBER;
    v_duplicate      NUMBER;
    v_enrolled_count NUMBER;


BEGIN
    BEGIN
        SELECT Capacity
        INTO v_capacity
        FROM COURSES
        WHERE CourseID = p_course_id
        FOR UPDATE;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20003,
                'Course does not exist.'
            );
    END;


    BEGIN
        SELECT 1
        INTO v_student_exists
        FROM STUDENTS
        WHERE StudentID = p_student_id;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20004,
                'Student does not exist.'
            );
    END;



    SELECT COUNT(*)
    INTO v_duplicate
    FROM ENROLLMENTS
    WHERE CourseID = p_course_id
      AND StudentID = p_student_id
      AND Status IN ('ENROLLED', 'COMPLETED');

    IF v_duplicate > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Student is already enrolled in or has completed this course.'
        );
    END IF;



    SELECT COUNT(*)
    INTO v_enrolled_count
    FROM ENROLLMENTS
    WHERE CourseID = p_course_id
      AND Status = 'ENROLLED';



    IF v_enrolled_count >= v_capacity THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Course capacity is full.'
        );
    END IF;



    INSERT INTO ENROLLMENTS (
        EnrollID,
        CourseID,
        StudentID,
        EnrollDate,
        Grade,
        Status
    )
    VALUES (
        enrollments_seq.NEXTVAL,
        p_course_id,
        p_student_id,
        SYSDATE,
        NULL,
        'ENROLLED'
    );

END;
/
