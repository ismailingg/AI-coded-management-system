-- ============================================
-- University Course Registration & Transcript System
-- Sample Data Insertion Script
-- Date: 2025
-- ============================================

-- Clear existing data (in reverse order of dependencies)
-- NOTE: Triggers on ENROLLMENT may cause issues when deleting parent records like SECTION.
-- We temporarily disable the triggers that might cause mutation errors or constraints.
BEGIN
    -- Disable triggers that cause mutating table errors during massive ops
    EXECUTE IMMEDIATE 'ALTER TRIGGER TRG_UPDATE_ENROLLMENT_COUNT DISABLE';
    EXECUTE IMMEDIATE 'ALTER TRIGGER TRG_CHECK_DUPLICATE_ENROLLMENT DISABLE'; 
    -- Also disable prerequisites check for seed data to make it faster and avoid order issues if any
    EXECUTE IMMEDIATE 'ALTER TRIGGER TRG_CHECK_PREREQUISITES DISABLE';
    EXECUTE IMMEDIATE 'ALTER TRIGGER TRG_CHECK_SECTION_CAPACITY DISABLE';
EXCEPTION
    WHEN OTHERS THEN NULL; -- Ignore if trigger doesn't exist yet
END;
/

DELETE FROM GRADE;
DELETE FROM ENROLLMENT;
DELETE FROM SECTION;
DELETE FROM PREREQUISITE;
DELETE FROM COURSE;
DELETE FROM FACULTY;
DELETE FROM STUDENT;
DELETE FROM DEPARTMENT;

-- Re-enable triggers
BEGIN
    EXECUTE IMMEDIATE 'ALTER TRIGGER TRG_UPDATE_ENROLLMENT_COUNT ENABLE';
    EXECUTE IMMEDIATE 'ALTER TRIGGER TRG_CHECK_DUPLICATE_ENROLLMENT ENABLE';
    EXECUTE IMMEDIATE 'ALTER TRIGGER TRG_CHECK_PREREQUISITES ENABLE';
    EXECUTE IMMEDIATE 'ALTER TRIGGER TRG_CHECK_SECTION_CAPACITY ENABLE';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

-- ============================================
-- Insert Departments
-- ============================================
MERGE INTO DEPARTMENT d USING (
    SELECT 'DEPT0001' as ID, 'Computer Science' as Name, 'Dr. Ahmed Khan' as Head, 'Engineering Building A' as Loc FROM DUAL UNION ALL
    SELECT 'DEPT0002', 'Mathematics', 'Dr. Sarah Williams', 'Science Building B' FROM DUAL UNION ALL
    SELECT 'DEPT0003', 'Physics', 'Dr. Muhammad Ali', 'Science Building C' FROM DUAL UNION ALL
    SELECT 'DEPT0004', 'English', 'Dr. Emily Johnson', 'Arts Building D' FROM DUAL
) src ON (d.DepartmentID = src.ID)
WHEN NOT MATCHED THEN 
    INSERT (DepartmentID, DepartmentName, HeadOfDepartment, BuildingLocation) 
    VALUES (src.ID, src.Name, src.Head, src.Loc);

-- ============================================
-- Insert Students
-- ============================================
MERGE INTO STUDENT s USING (
    SELECT '23K-0610' as ID, 'Syed Ismail' as FName, 'Ahmed' as LName, 'syed.ahmed@university.edu' as Email, DATE '2005-01-15' as Dob, '0300-1234567' as Phone, DATE '2023-09-01' as Adm, 'DEPT0001' as Dept FROM DUAL UNION ALL
    SELECT '23K-0518', 'Eman', 'Iftikhar', 'eman.iftikhar@university.edu', DATE '2005-03-20', '0300-2345678', DATE '2023-09-01', 'DEPT0001' FROM DUAL UNION ALL
    SELECT '23K-0669', 'Sara', 'Iqbal', 'sara.iqbal@university.edu', DATE '2005-05-10', '0300-3456789', DATE '2023-09-01', 'DEPT0001' FROM DUAL UNION ALL
    SELECT '23K-0321', 'Ali', 'Hassan', 'ali.hassan@university.edu', DATE '2004-12-05', '0300-4567890', DATE '2023-09-01', 'DEPT0001' FROM DUAL UNION ALL
    SELECT '23K-0456', 'Fatima', 'Rashid', 'fatima.rashid@university.edu', DATE '2005-07-25', '0300-5678901', DATE '2023-09-01', 'DEPT0002' FROM DUAL
) src ON (s.StudentID = src.ID)
WHEN NOT MATCHED THEN
    INSERT (StudentID, FirstName, LastName, Email, DateOfBirth, PhoneNumber, AdmissionDate, DepartmentID)
    VALUES (src.ID, src.FName, src.LName, src.Email, src.Dob, src.Phone, src.Adm, src.Dept);

-- ============================================
-- Insert Faculty
-- ============================================
MERGE INTO FACULTY f USING (
    SELECT 'FAC0001' as ID, 'Dr. Ahmed' as FName, 'Khan' as LName, 'ahmed.khan@university.edu' as Email, '021-1234567' as Phone, 'DEPT0001' as Dept, 'Professor' as Desig FROM DUAL UNION ALL
    SELECT 'FAC0002', 'Dr. Sarah', 'Williams', 'sarah.williams@university.edu', '021-2345678', 'DEPT0002', 'Associate Professor' FROM DUAL UNION ALL
    SELECT 'FAC0003', 'Dr. Muhammad', 'Ali', 'muhammad.ali@university.edu', '021-3456789', 'DEPT0003', 'Assistant Professor' FROM DUAL UNION ALL
    SELECT 'FAC0004', 'Dr. Emily', 'Johnson', 'emily.johnson@university.edu', '021-4567890', 'DEPT0004', 'Professor' FROM DUAL UNION ALL
    SELECT 'FAC0005', 'Dr. Hassan', 'Raza', 'hassan.raza@university.edu', '021-5678901', 'DEPT0001', 'Associate Professor' FROM DUAL
) src ON (f.FacultyID = src.ID)
WHEN NOT MATCHED THEN
    INSERT (FacultyID, FirstName, LastName, Email, PhoneNumber, DepartmentID, Designation)
    VALUES (src.ID, src.FName, src.LName, src.Email, src.Phone, src.Dept, src.Desig);

-- ============================================
-- Insert Courses
-- ============================================
MERGE INTO COURSE c USING (
    SELECT 'CS1001' as ID, 'Introduction to Programming' as Name, 3 as Cr, 'DEPT0001' as Dept, 'Basic programming concepts and structured programming' as Descrip FROM DUAL UNION ALL
    SELECT 'CS2001', 'Data Structures', 3, 'DEPT0001', 'Arrays, linked lists, stacks, queues, trees, graphs' FROM DUAL UNION ALL
    SELECT 'CS2002', 'Database Systems', 3, 'DEPT0001', 'Database design, SQL, normalization, transactions' FROM DUAL UNION ALL
    SELECT 'CS3001', 'Algorithm Analysis', 3, 'DEPT0001', 'Time and space complexity, dynamic programming, greedy algorithms' FROM DUAL UNION ALL
    SELECT 'MATH1001', 'Calculus I', 3, 'DEPT0002', 'Limits, derivatives, integrals' FROM DUAL UNION ALL
    SELECT 'MATH1002', 'Discrete Mathematics', 3, 'DEPT0002', 'Sets, logic, proofs, combinatorics, graph theory' FROM DUAL UNION ALL
    SELECT 'CS4001', 'Operating Systems', 3, 'DEPT0001', 'Process management, memory management, file systems' FROM DUAL
) src ON (c.CourseID = src.ID)
WHEN NOT MATCHED THEN
    INSERT (CourseID, CourseName, CreditHours, DepartmentID, Description)
    VALUES (src.ID, src.Name, src.Cr, src.Dept, src.Descrip);

-- ============================================
-- Insert Prerequisites
-- ============================================
MERGE INTO PREREQUISITE p USING (
    SELECT 'CS2001' as CID, 'CS1001' as PID, 'C' as Grade FROM DUAL UNION ALL
    SELECT 'CS2002', 'CS1001', 'C' FROM DUAL UNION ALL
    SELECT 'CS3001', 'CS2001', 'C' FROM DUAL UNION ALL
    SELECT 'CS3001', 'MATH1002', 'C' FROM DUAL UNION ALL
    SELECT 'CS4001', 'CS2001', 'C' FROM DUAL
) src ON (p.CourseID = src.CID AND p.PrerequisiteID = src.PID)
WHEN NOT MATCHED THEN
    INSERT (CourseID, PrerequisiteID, MinGrade) VALUES (src.CID, src.PID, src.Grade);

-- ============================================
-- Insert Sections
-- ============================================
MERGE INTO SECTION s USING (
    SELECT 'SEC0001' as ID, 'CS1001' as CID, 'FAC0001' as FID, 'FALL' as Sem, 2024 as Yr, 30 as Cap, 4 as Enr FROM DUAL UNION ALL
    SELECT 'SEC0002', 'CS2001', 'FAC0005', 'FALL', 2024, 25, 2 FROM DUAL UNION ALL
    SELECT 'SEC0003', 'CS2002', 'FAC0005', 'FALL', 2024, 30, 3 FROM DUAL UNION ALL
    SELECT 'SEC0004', 'MATH1001', 'FAC0002', 'FALL', 2024, 40, 2 FROM DUAL UNION ALL
    SELECT 'SEC0005', 'MATH1002', 'FAC0002', 'FALL', 2024, 35, 1 FROM DUAL UNION ALL
    SELECT 'SEC0006', 'CS1001', 'FAC0001', 'SPRING', 2024, 30, 0 FROM DUAL UNION ALL
    SELECT 'SEC0007', 'CS3001', 'FAC0001', 'SPRING', 2024, 25, 0 FROM DUAL
) src ON (s.SectionID = src.ID)
WHEN NOT MATCHED THEN
    INSERT (SectionID, CourseID, FacultyID, Semester, Year, Capacity, EnrollmentCount)
    VALUES (src.ID, src.CID, src.FID, src.Sem, src.Yr, src.Cap, src.Enr);

-- ============================================
-- Insert Enrollments
-- ============================================
-- Using separate INSERTs with exception handling block or MERGE if no unique constraint other than PK
-- ENROLLMENT has UQ_STUDENT_SECTION (StudentID, SectionID)
MERGE INTO ENROLLMENT e USING (
    SELECT '23K-0610' as SID, 'SEC0001' as SecID, DATE '2024-08-15' as EDate, 'ENROLLED' as Stat, 'APPROVED' as Appr FROM DUAL UNION ALL
    SELECT '23K-0518', 'SEC0001', DATE '2024-08-15', 'ENROLLED', 'APPROVED' FROM DUAL UNION ALL
    SELECT '23K-0669', 'SEC0001', DATE '2024-08-15', 'ENROLLED', 'APPROVED' FROM DUAL UNION ALL
    SELECT '23K-0321', 'SEC0001', DATE '2024-08-16', 'ENROLLED', 'APPROVED' FROM DUAL UNION ALL
    SELECT '23K-0610', 'SEC0002', DATE '2024-08-15', 'ENROLLED', 'APPROVED' FROM DUAL UNION ALL
    SELECT '23K-0518', 'SEC0002', DATE '2024-08-16', 'ENROLLED', 'APPROVED' FROM DUAL UNION ALL
    SELECT '23K-0610', 'SEC0003', DATE '2024-08-15', 'ENROLLED', 'APPROVED' FROM DUAL UNION ALL
    SELECT '23K-0518', 'SEC0003', DATE '2024-08-16', 'ENROLLED', 'APPROVED' FROM DUAL UNION ALL
    SELECT '23K-0669', 'SEC0003', DATE '2024-08-16', 'ENROLLED', 'APPROVED' FROM DUAL UNION ALL
    SELECT '23K-0610', 'SEC0004', DATE '2024-08-15', 'ENROLLED', 'APPROVED' FROM DUAL UNION ALL
    SELECT '23K-0456', 'SEC0004', DATE '2024-08-16', 'ENROLLED', 'APPROVED' FROM DUAL UNION ALL
    SELECT '23K-0669', 'SEC0005', DATE '2024-08-16', 'ENROLLED', 'APPROVED' FROM DUAL
) src ON (e.StudentID = src.SID AND e.SectionID = src.SecID)
WHEN NOT MATCHED THEN
    INSERT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES (src.SID, src.SecID, src.EDate, src.Stat, src.Appr);

-- ============================================
-- Insert Grades
-- ============================================
-- Need to lookup EnrollmentID because it's auto-generated
MERGE INTO GRADE g USING (
    SELECT e.EnrollmentID as EID, 'A' as Val, 4.0 as Pts, DATE '2024-12-15' as ADate FROM ENROLLMENT e WHERE e.StudentID='23K-0610' AND e.SectionID='SEC0001' UNION ALL
    SELECT e.EnrollmentID, 'A-', 3.7, DATE '2024-12-15' FROM ENROLLMENT e WHERE e.StudentID='23K-0518' AND e.SectionID='SEC0001' UNION ALL
    SELECT e.EnrollmentID, 'B+', 3.3, DATE '2024-12-15' FROM ENROLLMENT e WHERE e.StudentID='23K-0669' AND e.SectionID='SEC0001' UNION ALL
    SELECT e.EnrollmentID, 'B', 3.0, DATE '2024-12-15' FROM ENROLLMENT e WHERE e.StudentID='23K-0321' AND e.SectionID='SEC0001' UNION ALL
    SELECT e.EnrollmentID, 'A-', 3.7, DATE '2024-12-15' FROM ENROLLMENT e WHERE e.StudentID='23K-0610' AND e.SectionID='SEC0002' UNION ALL
    SELECT e.EnrollmentID, 'B+', 3.3, DATE '2024-12-15' FROM ENROLLMENT e WHERE e.StudentID='23K-0518' AND e.SectionID='SEC0002' UNION ALL
    SELECT e.EnrollmentID, 'A', 4.0, DATE '2024-12-20' FROM ENROLLMENT e WHERE e.StudentID='23K-0610' AND e.SectionID='SEC0003' UNION ALL
    SELECT e.EnrollmentID, 'A-', 3.7, DATE '2024-12-20' FROM ENROLLMENT e WHERE e.StudentID='23K-0518' AND e.SectionID='SEC0003' UNION ALL
    SELECT e.EnrollmentID, 'B', 3.0, DATE '2024-12-20' FROM ENROLLMENT e WHERE e.StudentID='23K-0669' AND e.SectionID='SEC0003' UNION ALL
    SELECT e.EnrollmentID, 'B+', 3.3, DATE '2024-12-15' FROM ENROLLMENT e WHERE e.StudentID='23K-0610' AND e.SectionID='SEC0004' UNION ALL
    SELECT e.EnrollmentID, 'A', 4.0, DATE '2024-12-15' FROM ENROLLMENT e WHERE e.StudentID='23K-0456' AND e.SectionID='SEC0004' UNION ALL
    SELECT e.EnrollmentID, 'A-', 3.7, DATE '2024-12-15' FROM ENROLLMENT e WHERE e.StudentID='23K-0669' AND e.SectionID='SEC0005'
) src ON (g.EnrollmentID = src.EID)
WHEN NOT MATCHED THEN
    INSERT (EnrollmentID, GradeValue, Points, AssignmentDate)
    VALUES (src.EID, src.Val, src.Pts, src.ADate);

-- ============================================
-- Commit the transaction
-- ============================================
COMMIT;

-- ============================================
-- Verification Queries
-- ============================================
-- SELECT COUNT(*) FROM DEPARTMENT; -- Should return 4
-- SELECT COUNT(*) FROM STUDENT; -- Should return 5
-- SELECT COUNT(*) FROM FACULTY; -- Should return 5
-- SELECT COUNT(*) FROM COURSE; -- Should return 7
-- SELECT COUNT(*) FROM PREREQUISITE; -- Should return 5
-- SELECT COUNT(*) FROM SECTION; -- Should return 7
-- SELECT COUNT(*) FROM ENROLLMENT; -- Should return 12
-- SELECT COUNT(*) FROM GRADE; -- Should return 12

-- ============================================
-- Sample Data Insertion Complete
-- ============================================

