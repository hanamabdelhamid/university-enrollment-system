INSERT INTO ENROLLMENTS
(EnrollID, CourseID, StudentID, EnrollDate, Grade, Status)
VALUES
(enrollments_seq.NEXTVAL, 1, 1, SYSDATE, 90, 'COMPLETED');

INSERT INTO ENROLLMENTS
(EnrollID, CourseID, StudentID, EnrollDate, Grade, Status)
VALUES
(enrollments_seq.NEXTVAL, 2, 1, SYSDATE, 85, 'COMPLETED');

INSERT INTO ENROLLMENTS
(EnrollID, CourseID, StudentID, EnrollDate, Grade, Status)
VALUES
(enrollments_seq.NEXTVAL, 1, 2, SYSDATE, NULL, 'ENROLLED');

INSERT INTO ENROLLMENTS
(EnrollID, CourseID, StudentID, EnrollDate, Grade, Status)
VALUES
(enrollments_seq.NEXTVAL, 3, 3, SYSDATE, NULL, 'ENROLLED');

INSERT INTO ENROLLMENTS
(EnrollID, CourseID, StudentID, EnrollDate, Grade, Status)
VALUES
(enrollments_seq.NEXTVAL, 4, 4, SYSDATE, 70, 'DROPPED');
COMMIT;
SELECT * FROM ENROLLMENTS;
