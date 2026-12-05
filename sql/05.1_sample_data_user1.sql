INSERT INTO COURSES
(CourseID, Title, Department, Credits, Capacity)
VALUES
(courses_seq.NEXTVAL, 'Database Systems', 'Computer Science', 3, 40);

INSERT INTO COURSES
(CourseID, Title, Department, Credits, Capacity)
VALUES
(courses_seq.NEXTVAL, 'Artificial Intelligence', 'Computer Science', 3, 35);

INSERT INTO COURSES
(CourseID, Title, Department, Credits, Capacity)
VALUES
(courses_seq.NEXTVAL, 'Data Mining', 'Information Systems', 3, 30);

INSERT INTO COURSES
(CourseID, Title, Department, Credits, Capacity)
VALUES
(courses_seq.NEXTVAL, 'Big Data', 'Information Systems', 3, 35);

INSERT INTO COURSES
(CourseID, Title, Department, Credits, Capacity)
VALUES
(courses_seq.NEXTVAL, 'Business Intelligence', 'Information Systems', 3, 40);


INSERT INTO STUDENTS
(StudentID, Name, Phone)
VALUES
(students_seq.NEXTVAL, 'Ahmed Mohamed', '01010000001');

INSERT INTO STUDENTS
(StudentID, Name, Phone)
VALUES
(students_seq.NEXTVAL, 'Mohamed Ali', '01010000002');

INSERT INTO STUDENTS
(StudentID, Name, Phone)
VALUES
(students_seq.NEXTVAL, 'Omar Hassan', '01010000003');

INSERT INTO STUDENTS
(StudentID, Name, Phone)
VALUES
(students_seq.NEXTVAL, 'Ali Mahmoud', '01010000004');

INSERT INTO STUDENTS
(StudentID, Name, Phone)
VALUES
(students_seq.NEXTVAL, 'Youssef Ahmed', '01010000005');






COMMIT;



SELECT * FROM COURSES;

SELECT * FROM STUDENTS;


