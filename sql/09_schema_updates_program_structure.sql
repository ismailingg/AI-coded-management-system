-- ============================================
-- Schema Updates for Program and Semester Management
-- ============================================

-- 1. Add Program Column to Student
-- Assuming simplified programs: 'CS' (Computer Science), 'SE' (Software Engineering), etc.
ALTER TABLE STUDENT ADD Program VARCHAR2(10) DEFAULT 'CS';

-- 2. Add CurrentSemester Column to Student
-- Tracks which semester the student is currently in (1-8)
ALTER TABLE STUDENT ADD CurrentSemester NUMBER(2) DEFAULT 1;

-- 3. Create PROGRAM_COURSE Table
-- Maps which courses belong to which program and semester
CREATE TABLE PROGRAM_COURSE (
    Program VARCHAR2(10) NOT NULL,       -- e.g., 'CS'
    Semester NUMBER(2) NOT NULL,         -- e.g., 1
    CourseID VARCHAR2(10) NOT NULL,
    CONSTRAINT PK_PROGRAM_COURSE PRIMARY KEY (Program, Semester, CourseID),
    CONSTRAINT FK_PC_COURSE FOREIGN KEY (CourseID) 
        REFERENCES COURSE(CourseID) ON DELETE CASCADE,
    CONSTRAINT CHK_PC_SEMESTER CHECK (Semester BETWEEN 1 AND 8)
);

-- 4. Populate Sample Data for PROGRAM_COURSE (Assuming standard curriculum)

-- Semester 1 (CS)
INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 1, 'CS1001'); -- Intro to Computing (Sample ID)
-- Note: We need to ensure these CourseIDs actually exist in your COURSE table.
-- Based on previous schema, IDs are like CSxxxx. Let's assume some standard mapping or insert if missing.
-- For now, I will insert sample mappings based on existing courses if possible, or generic ones.

-- Let's update COURSE table to ensure we have some courses to map if empty
-- Check existing courses first in your system, but here are standard inserts if needed:
-- (You can run these safely; if ID exists, it might error but we can ignore or use MERGE)

-- Semester 1
MERGE INTO COURSE c USING DUAL ON (c.CourseID = 'CS1001')
WHEN NOT MATCHED THEN INSERT (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS1001', 'Programming Fundamentals', 3, 'DEPT0001');

MERGE INTO COURSE c USING DUAL ON (c.CourseID = 'CS1002')
WHEN NOT MATCHED THEN INSERT (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS1002', 'Intro to ICT', 2, 'DEPT0001');

-- Semester 2
MERGE INTO COURSE c USING DUAL ON (c.CourseID = 'CS1003')
WHEN NOT MATCHED THEN INSERT (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS1003', 'Object Oriented Programming', 3, 'DEPT0001');

-- Map them
INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 1, 'CS1001');
INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 1, 'CS1002');
INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 2, 'CS1003');

COMMIT;

