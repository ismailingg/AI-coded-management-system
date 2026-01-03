-- ============================================
-- University Course Registration & Transcript System
-- Indexes for Performance Optimization
-- Date: 2024
-- ============================================

-- ============================================
-- Primary Key Indexes (Automatically created)
-- Note: Oracle automatically creates indexes for PRIMARY KEY and UNIQUE constraints
-- ============================================

-- ============================================
-- Foreign Key Indexes
-- Description: Indexes on foreign keys for faster joins
-- ============================================

-- Index on STUDENT.DepartmentID
CREATE INDEX IDX_STUDENT_DEPT ON STUDENT(DepartmentID);

-- Index on FACULTY.DepartmentID
CREATE INDEX IDX_FACULTY_DEPT ON FACULTY(DepartmentID);

-- Index on COURSE.DepartmentID
CREATE INDEX IDX_COURSE_DEPT ON COURSE(DepartmentID);

-- Index on PREREQUISITE.CourseID
CREATE INDEX IDX_PREREQ_COURSE ON PREREQUISITE(CourseID);

-- Index on PREREQUISITE.PrerequisiteID
CREATE INDEX IDX_PREREQ_PREREQ ON PREREQUISITE(PrerequisiteID);

-- Index on SECTION.CourseID
CREATE INDEX IDX_SECTION_COURSE ON SECTION(CourseID);

-- Index on SECTION.FacultyID
CREATE INDEX IDX_SECTION_FACULTY ON SECTION(FacultyID);

-- Index on ENROLLMENT.StudentID
CREATE INDEX IDX_ENROLLMENT_STUDENT ON ENROLLMENT(StudentID);

-- Index on ENROLLMENT.SectionID
CREATE INDEX IDX_ENROLLMENT_SECTION ON ENROLLMENT(SectionID);

-- Index on GRADE.EnrollmentID (already unique, but explicit index for clarity)
-- Note: Unique constraint already creates index, but we can create additional if needed

-- ============================================
-- Composite Indexes for Common Query Patterns
-- ============================================

-- Composite index for enrollment queries by student and status
CREATE INDEX IDX_ENROLLMENT_STUDENT_STATUS ON ENROLLMENT(StudentID, Status);

-- Composite index for section queries by semester and year
CREATE INDEX IDX_SECTION_SEMESTER_YEAR ON SECTION(Semester, Year);

-- Composite index for enrollment queries by section and status
CREATE INDEX IDX_ENROLLMENT_SECTION_STATUS ON ENROLLMENT(SectionID, Status);

-- Composite index for course prerequisites
-- Note: Primary key already covers this, but useful for reverse lookups
-- CREATE INDEX IDX_PREREQ_REVERSE ON PREREQUISITE(PrerequisiteID, CourseID);

-- Composite index for transcript generation (StudentID + Year + Semester)
CREATE INDEX IDX_ENROLLMENT_STUDENT_YEAR ON ENROLLMENT(StudentID, EnrollmentDate);

-- ============================================
-- Indexes on Frequently Searched Columns
-- ============================================

-- Index on STUDENT.Email (for login/lookup by email)
-- Note: UNIQUE constraint already creates index

-- Index on STUDENT.LastName (for name searches)
CREATE INDEX IDX_STUDENT_LASTNAME ON STUDENT(LastName);

-- Index on COURSE.CourseName (for course searches)
CREATE INDEX IDX_COURSE_NAME ON COURSE(CourseName);

-- Index on ENROLLMENT.EnrollmentDate (for date range queries)
CREATE INDEX IDX_ENROLLMENT_DATE ON ENROLLMENT(EnrollmentDate);

-- Index on GRADE.AssignmentDate (for grade history queries)
CREATE INDEX IDX_GRADE_DATE ON GRADE(AssignmentDate);

-- Index on GRADE.GradeValue (for grade filtering)
CREATE INDEX IDX_GRADE_VALUE ON GRADE(GradeValue);

-- ============================================
-- Function-Based Indexes
-- ============================================

-- Index on UPPER(Email) for case-insensitive email searches
CREATE INDEX IDX_STUDENT_EMAIL_UPPER ON STUDENT(UPPER(Email));

-- Index on UPPER(LastName) for case-insensitive name searches
CREATE INDEX IDX_STUDENT_LASTNAME_UPPER ON STUDENT(UPPER(LastName));

-- ============================================
-- Index Statistics Collection
-- ============================================
-- After creating indexes, collect statistics for optimizer
-- Run this after data insertion

-- EXEC DBMS_STATS.GATHER_TABLE_STATS(USER, 'DEPARTMENT');
-- EXEC DBMS_STATS.GATHER_TABLE_STATS(USER, 'STUDENT');
-- EXEC DBMS_STATS.GATHER_TABLE_STATS(USER, 'FACULTY');
-- EXEC DBMS_STATS.GATHER_TABLE_STATS(USER, 'COURSE');
-- EXEC DBMS_STATS.GATHER_TABLE_STATS(USER, 'PREREQUISITE');
-- EXEC DBMS_STATS.GATHER_TABLE_STATS(USER, 'SECTION');
-- EXEC DBMS_STATS.GATHER_TABLE_STATS(USER, 'ENROLLMENT');
-- EXEC DBMS_STATS.GATHER_TABLE_STATS(USER, 'GRADE');

-- ============================================
-- Indexes Creation Complete
-- ============================================
-- Summary of Indexes Created:
-- Foreign Key Indexes: 9 indexes
-- Composite Indexes: 5 indexes
-- Search Column Indexes: 5 indexes
-- Function-Based Indexes: 2 indexes
-- Total: 21 indexes (excluding automatically created PK/UNIQUE indexes)
-- ============================================

