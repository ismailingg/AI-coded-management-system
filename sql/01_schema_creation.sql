-- ============================================
-- University Course Registration & Transcript System
-- Schema Creation Script
-- Compatibility: Oracle 11g, 12c, 18c11, 19c, 21c
-- ============================================

-- Drop existing objects (in reverse order of dependencies)
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE GRADE CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE ENROLLMENT CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE PREREQUISITE CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE SECTION CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE COURSE CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE FACULTY CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE STUDENT CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE DEPARTMENT CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
-- Drop Sequences
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_enrollment_id';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_grade_id';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

-- ============================================
-- Table: DEPARTMENT
-- ============================================
CREATE TABLE DEPARTMENT (
    DepartmentID VARCHAR2(10) PRIMARY KEY,
    DepartmentName VARCHAR2(100) NOT NULL UNIQUE,
    HeadOfDepartment VARCHAR2(100) NOT NULL,
    BuildingLocation VARCHAR2(50),
    CONSTRAINT CHK_DEPT_ID CHECK (REGEXP_LIKE(DepartmentID, '^DEPT[0-9]{4}$'))
);

-- ============================================
-- Table: STUDENT
-- ============================================
CREATE TABLE STUDENT (
    StudentID VARCHAR2(10) PRIMARY KEY,
    FirstName VARCHAR2(50) NOT NULL,
    LastName VARCHAR2(50) NOT NULL,
    Email VARCHAR2(100) NOT NULL UNIQUE,
    DateOfBirth DATE NOT NULL,
    PhoneNumber VARCHAR2(15),
    AdmissionDate DATE NOT NULL,
    Program VARCHAR2(10) DEFAULT 'CS' NOT NULL, -- Program (CS, SE, ENG, MATH, PHY, etc.)
    CurrentSemester NUMBER(2) DEFAULT 1, -- Current semester
    CONSTRAINT CHK_STUDENT_ID CHECK (REGEXP_LIKE(StudentID, '^[0-9]{2}K-[0-9]{4}$')),
    CONSTRAINT CHK_EMAIL_FORMAT CHECK (REGEXP_LIKE(Email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'))
);

-- ============================================
-- Table: FACULTY
-- ============================================
CREATE TABLE FACULTY (
    FacultyID VARCHAR2(10) PRIMARY KEY,
    FirstName VARCHAR2(50) NOT NULL,
    LastName VARCHAR2(50) NOT NULL,
    Email VARCHAR2(100) NOT NULL UNIQUE,
    PhoneNumber VARCHAR2(15),
    DepartmentID VARCHAR2(10) NOT NULL,
    Designation VARCHAR2(50) NOT NULL,
    Specialization VARCHAR2(100), -- Added: To store what subject they teach
    CONSTRAINT FK_FACULTY_DEPT FOREIGN KEY (DepartmentID) 
        REFERENCES DEPARTMENT(DepartmentID) ON DELETE CASCADE,
    CONSTRAINT CHK_FACULTY_ID CHECK (REGEXP_LIKE(FacultyID, '^FAC[0-9]{4}$')),
    CONSTRAINT CHK_FACULTY_EMAIL CHECK (REGEXP_LIKE(Email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'))
);

-- ============================================
-- Table: COURSE
-- ============================================
CREATE TABLE COURSE (
    CourseID VARCHAR2(10) PRIMARY KEY,
    CourseName VARCHAR2(100) NOT NULL,
    CreditHours NUMBER(2) NOT NULL,
    DepartmentID VARCHAR2(10) NOT NULL,
    Description VARCHAR2(500),
    CONSTRAINT FK_COURSE_DEPT FOREIGN KEY (DepartmentID) 
        REFERENCES DEPARTMENT(DepartmentID) ON DELETE CASCADE,
    CONSTRAINT CHK_COURSE_ID CHECK (REGEXP_LIKE(CourseID, '^CS[0-9]{4}$|^MATH[0-9]{4}$|^PHY[0-9]{4}$|^ENG[0-9]{4}$')),
    CONSTRAINT CHK_CREDIT_HOURS CHECK (CreditHours > 0 AND CreditHours <= 6)
);

-- ============================================
-- Table: PREREQUISITE
-- ============================================
CREATE TABLE PREREQUISITE (
    CourseID VARCHAR2(10) NOT NULL,
    PrerequisiteID VARCHAR2(10) NOT NULL,
    MinGrade VARCHAR2(2) DEFAULT 'C',
    CONSTRAINT PK_PREREQUISITE PRIMARY KEY (CourseID, PrerequisiteID),
    CONSTRAINT FK_PREREQ_COURSE FOREIGN KEY (CourseID) 
        REFERENCES COURSE(CourseID) ON DELETE CASCADE,
    CONSTRAINT FK_PREREQ_PREREQ FOREIGN KEY (PrerequisiteID) 
        REFERENCES COURSE(CourseID) ON DELETE CASCADE,
    CONSTRAINT CHK_NO_SELF_PREREQ CHECK (CourseID != PrerequisiteID),
    CONSTRAINT CHK_MIN_GRADE CHECK (MinGrade IN ('A+', 'A', 'A-', 'B+', 'B', 'B-', 'C+', 'C', 'C-', 'D+', 'D', 'F'))
);

-- ============================================
-- Table: SECTION
-- ============================================
CREATE TABLE SECTION (
    SectionID VARCHAR2(15) PRIMARY KEY,
    CourseID VARCHAR2(10) NOT NULL,
    FacultyID VARCHAR2(10) NOT NULL,
    Semester VARCHAR2(10) NOT NULL,
    Year NUMBER(4) NOT NULL,
    Capacity NUMBER(3) DEFAULT 30 NOT NULL,
    EnrollmentCount NUMBER(3) DEFAULT 0,
    SectionName VARCHAR2(1) DEFAULT 'A', -- Added: Section Name (A, B, C...)
    CONSTRAINT FK_SECTION_COURSE FOREIGN KEY (CourseID) 
        REFERENCES COURSE(CourseID) ON DELETE CASCADE,
    CONSTRAINT FK_SECTION_FACULTY FOREIGN KEY (FacultyID) 
        REFERENCES FACULTY(FacultyID) ON DELETE SET NULL,
    CONSTRAINT CHK_SECTION_ID CHECK (REGEXP_LIKE(SectionID, '^SEC[0-9]{4}$')),
    CONSTRAINT CHK_SEMESTER CHECK (Semester IN ('FALL', 'SPRING', 'SUMMER')),
    CONSTRAINT CHK_YEAR CHECK (Year >= 2020 AND Year <= 2030),
    CONSTRAINT CHK_CAPACITY CHECK (Capacity > 0 AND Capacity <= 100),
    CONSTRAINT CHK_ENROLLMENT_COUNT CHECK (EnrollmentCount >= 0 AND EnrollmentCount <= Capacity)
);

-- ============================================
-- Table: ENROLLMENT
-- ============================================
CREATE TABLE ENROLLMENT (
    EnrollmentID NUMBER PRIMARY KEY,
    StudentID VARCHAR2(10) NOT NULL,
    SectionID VARCHAR2(15) NOT NULL,
    EnrollmentDate DATE DEFAULT SYSDATE,
    Status VARCHAR2(20) DEFAULT 'ENROLLED',
    ApprovalStatus VARCHAR2(20) DEFAULT 'PENDING',
    CONSTRAINT FK_ENROLLMENT_STUDENT FOREIGN KEY (StudentID) 
        REFERENCES STUDENT(StudentID) ON DELETE CASCADE,
    CONSTRAINT FK_ENROLLMENT_SECTION FOREIGN KEY (SectionID) 
        REFERENCES SECTION(SectionID) ON DELETE CASCADE,
    CONSTRAINT CHK_ENROLLMENT_STATUS CHECK (Status IN ('ENROLLED', 'DROPPED', 'WITHDRAWN', 'COMPLETED')),
    CONSTRAINT CHK_APPROVAL_STATUS CHECK (ApprovalStatus IN ('APPROVED', 'PENDING', 'REJECTED')),
    CONSTRAINT UQ_STUDENT_SECTION UNIQUE (StudentID, SectionID)
);

-- Sequence and Trigger for ENROLLMENT ID
CREATE SEQUENCE seq_enrollment_id START WITH 1 INCREMENT BY 1;

CREATE OR REPLACE TRIGGER trg_enrollment_id
BEFORE INSERT ON ENROLLMENT
FOR EACH ROW
BEGIN
  IF :new.EnrollmentID IS NULL THEN
    SELECT seq_enrollment_id.NEXTVAL INTO :new.EnrollmentID FROM dual;
  END IF;
END;
/

-- ============================================
-- Table: GRADE
-- ============================================
CREATE TABLE GRADE (
    GradeID NUMBER PRIMARY KEY,
    EnrollmentID NUMBER NOT NULL UNIQUE,
    GradeValue VARCHAR2(2) NOT NULL,
    Points NUMBER(3,2) NOT NULL,
    AssignmentDate DATE DEFAULT SYSDATE,
    CONSTRAINT FK_GRADE_ENROLLMENT FOREIGN KEY (EnrollmentID) 
        REFERENCES ENROLLMENT(EnrollmentID) ON DELETE CASCADE,
    CONSTRAINT CHK_GRADE_VALUE CHECK (GradeValue IN ('A+', 'A', 'A-', 'B+', 'B', 'B-', 'C+', 'C', 'C-', 'D+', 'D', 'F', 'W', 'I')),
    CONSTRAINT CHK_POINTS CHECK (Points >= 0 AND Points <= 4.0)
);

-- Sequence and Trigger for GRADE ID
CREATE SEQUENCE seq_grade_id START WITH 1 INCREMENT BY 1;

CREATE OR REPLACE TRIGGER trg_grade_id
BEFORE INSERT ON GRADE
FOR EACH ROW
BEGIN
  IF :new.GradeID IS NULL THEN
    SELECT seq_grade_id.NEXTVAL INTO :new.GradeID FROM dual;
  END IF;
END;
/

-- ============================================
-- Comments
-- ============================================
COMMENT ON TABLE DEPARTMENT IS 'Stores department information';
COMMENT ON TABLE STUDENT IS 'Stores student information and links to department';
COMMENT ON TABLE FACULTY IS 'Stores faculty member information';
COMMENT ON TABLE COURSE IS 'Stores course information';
COMMENT ON TABLE PREREQUISITE IS 'Stores course prerequisites relationships';
COMMENT ON TABLE SECTION IS 'Stores course section information';
COMMENT ON TABLE ENROLLMENT IS 'Stores student course enrollments';
COMMENT ON TABLE GRADE IS 'Stores student grades for enrolled courses';

COMMENT ON COLUMN STUDENT.StudentID IS 'Primary key: Format XXK-XXXX';
COMMENT ON COLUMN FACULTY.FacultyID IS 'Primary key: Format FACXXXX';
COMMENT ON COLUMN COURSE.CourseID IS 'Primary key: Format CSXXXX, MATHXXXX, etc.';
COMMENT ON COLUMN SECTION.SectionID IS 'Primary key: Format SECXXXX';
COMMENT ON COLUMN ENROLLMENT.EnrollmentID IS 'Auto-generated primary key';
COMMENT ON COLUMN GRADE.EnrollmentID IS 'Unique foreign key linking to enrollment';
