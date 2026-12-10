
SAVEPOINT test_start;

BEGIN
    ENROLL_STUDENT(5, 5);
END;
/

SELECT *
FROM ENROLLMENTS
WHERE CourseID = 5
  AND StudentID = 5;

ROLLBACK TO test_start;



SAVEPOINT duplicate_test_start;

BEGIN
    ENROLL_STUDENT(5, 5);
END;
/

BEGIN
    ENROLL_STUDENT(5, 5);
END;
/

ROLLBACK TO duplicate_test_start;




SAVEPOINT capacity_test_start;

UPDATE COURSES
SET Capacity = 1
WHERE CourseID = 5;

BEGIN
    ENROLL_STUDENT(5, 5);
END;
/

BEGIN
    ENROLL_STUDENT(5, 2);
END;
/

ROLLBACK TO capacity_test_start;
