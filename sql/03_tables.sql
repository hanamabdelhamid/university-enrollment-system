


CREATE TABLE COURSES (
    CourseID NUMBER PRIMARY KEY,
    Title VARCHAR2(100) NOT NULL,
    Department VARCHAR2(50) NOT NULL,
    Credits NUMBER NOT NULL,
    Capacity NUMBER NOT NULL,

    CONSTRAINT chk_course_credits
        CHECK (Credits > 0),

    CONSTRAINT chk_course_capacity
        CHECK (Capacity > 0)
);



CREATE TABLE STUDENTS (
    StudentID NUMBER PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    Phone VARCHAR2(20) UNIQUE
);



CREATE TABLE ENROLLMENTS (
    EnrollID NUMBER PRIMARY KEY,
    CourseID NUMBER NOT NULL,
    StudentID NUMBER NOT NULL,
    EnrollDate DATE DEFAULT SYSDATE NOT NULL,
    Grade NUMBER(5,2),
    Status VARCHAR2(20) NOT NULL,

    CONSTRAINT fk_enroll_course
        FOREIGN KEY (CourseID)
        REFERENCES COURSES(CourseID),

    CONSTRAINT fk_enroll_student
        FOREIGN KEY (StudentID)
        REFERENCES STUDENTS(StudentID),

    CONSTRAINT chk_grade
        CHECK (Grade BETWEEN 0 AND 100),

    CONSTRAINT chk_enroll_status
        CHECK (Status IN ('ENROLLED', 'COMPLETED', 'DROPPED'))
);



CREATE TABLE ENROLLMENTS_LOG (
    LogID NUMBER PRIMARY KEY,
    EnrollID NUMBER NOT NULL,
    ActionType VARCHAR2(20) NOT NULL,
    ActionTime TIMESTAMP DEFAULT SYSTIMESTAMP
);

