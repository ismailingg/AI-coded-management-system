-- ============================================
-- Schema Updates for Sections, Assessments, and Attendance
-- ============================================

-- 1. Add SectionName to SECTION table
ALTER TABLE SECTION ADD SectionName VARCHAR2(5);

-- 2. Create Sequence for Section ID (to auto-generate SECxxxx)
CREATE SEQUENCE seq_section_id START WITH 10 INCREMENT BY 1;

-- 3. Create Trigger to auto-generate SectionID if null
CREATE OR REPLACE TRIGGER trg_section_id
BEFORE INSERT ON SECTION
FOR EACH ROW
BEGIN
  IF :new.SectionID IS NULL THEN
    SELECT 'SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0') INTO :new.SectionID FROM dual;
  END IF;
END;
/

-- 4. Assessment Table (e.g., Midterm, Quiz 1)
CREATE TABLE ASSESSMENT (
    AssessmentID NUMBER PRIMARY KEY,
    SectionID VARCHAR2(15) NOT NULL,
    AssessmentName VARCHAR2(50) NOT NULL,
    TotalMarks NUMBER(5,2) NOT NULL,
    Weightage NUMBER(3,2) DEFAULT 0, -- e.g. 0.20 for 20%
    CONSTRAINT FK_ASSESSMENT_SECTION FOREIGN KEY (SectionID) 
        REFERENCES SECTION(SectionID) ON DELETE CASCADE
);

CREATE SEQUENCE seq_assessment_id START WITH 1 INCREMENT BY 1;

CREATE OR REPLACE TRIGGER trg_assessment_id
BEFORE INSERT ON ASSESSMENT
FOR EACH ROW
BEGIN
  IF :new.AssessmentID IS NULL THEN
    SELECT seq_assessment_id.NEXTVAL INTO :new.AssessmentID FROM dual;
  END IF;
END;
/

-- 5. Assessment Result Table (Student Marks)
CREATE TABLE ASSESSMENT_RESULT (
    ResultID NUMBER PRIMARY KEY,
    AssessmentID NUMBER NOT NULL,
    EnrollmentID NUMBER NOT NULL,
    MarksObtained NUMBER(5,2) DEFAULT 0,
    CONSTRAINT FK_RESULT_ASSESSMENT FOREIGN KEY (AssessmentID) 
        REFERENCES ASSESSMENT(AssessmentID) ON DELETE CASCADE,
    CONSTRAINT FK_RESULT_ENROLLMENT FOREIGN KEY (EnrollmentID) 
        REFERENCES ENROLLMENT(EnrollmentID) ON DELETE CASCADE,
    CONSTRAINT UQ_ASSESSMENT_ENROLLMENT UNIQUE (AssessmentID, EnrollmentID)
);

CREATE SEQUENCE seq_result_id START WITH 1 INCREMENT BY 1;

CREATE OR REPLACE TRIGGER trg_result_id
BEFORE INSERT ON ASSESSMENT_RESULT
FOR EACH ROW
BEGIN
  IF :new.ResultID IS NULL THEN
    SELECT seq_result_id.NEXTVAL INTO :new.ResultID FROM dual;
  END IF;
END;
/

-- 6. Attendance Table
CREATE TABLE ATTENDANCE (
    AttendanceID NUMBER PRIMARY KEY,
    SectionID VARCHAR2(15) NOT NULL,
    EnrollmentID NUMBER NOT NULL,
    AttendanceDate DATE DEFAULT SYSDATE,
    Status VARCHAR2(10) NOT NULL, -- 'PRESENT', 'ABSENT', 'LATE'
    CONSTRAINT FK_ATTENDANCE_SECTION FOREIGN KEY (SectionID) 
        REFERENCES SECTION(SectionID) ON DELETE CASCADE,
    CONSTRAINT FK_ATTENDANCE_ENROLLMENT FOREIGN KEY (EnrollmentID) 
        REFERENCES ENROLLMENT(EnrollmentID) ON DELETE CASCADE,
    CONSTRAINT CHK_ATTENDANCE_STATUS CHECK (Status IN ('PRESENT', 'ABSENT', 'LATE'))
);

CREATE SEQUENCE seq_attendance_id START WITH 1 INCREMENT BY 1;

CREATE OR REPLACE TRIGGER trg_attendance_id
BEFORE INSERT ON ATTENDANCE
FOR EACH ROW
BEGIN
  IF :new.AttendanceID IS NULL THEN
    SELECT seq_attendance_id.NEXTVAL INTO :new.AttendanceID FROM dual;
  END IF;
END;
/

COMMIT;

