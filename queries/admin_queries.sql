-- ============================================
-- University Course Registration & Transcript System
-- Admin Function Queries
-- Created by: Sara Iqbal (23K-0669)
-- Date: 2024
-- ============================================

-- ============================================
-- Query 1: View All Students
-- Description: Lists all students in the system
-- ============================================
SELECT 
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    st.Email,
    st.PhoneNumber,
    st.DateOfBirth,
    st.AdmissionDate,
    d.DepartmentName,
    CALCULATE_CGPA(st.StudentID) AS CGPA,
    GET_TOTAL_CREDITS(st.StudentID) AS TotalCredits
FROM 
    STUDENT st
    JOIN DEPARTMENT d ON st.DepartmentID = d.DepartmentID
ORDER BY 
    st.StudentID;

-- ============================================
-- Query 2: View All Faculty
-- Description: Lists all faculty members
-- ============================================
SELECT 
    f.FacultyID,
    f.FirstName || ' ' || f.LastName AS FacultyName,
    f.Email,
    f.PhoneNumber,
    f.Designation,
    d.DepartmentName,
    COUNT(DISTINCT sec.SectionID) AS TotalSections
FROM 
    FACULTY f
    JOIN DEPARTMENT d ON f.DepartmentID = d.DepartmentID
    LEFT JOIN SECTION sec ON f.FacultyID = sec.FacultyID
GROUP BY 
    f.FacultyID,
    f.FirstName || ' ' || f.LastName,
    f.Email,
    f.PhoneNumber,
    f.Designation,
    d.DepartmentName
ORDER BY 
    f.FacultyID;

-- ============================================
-- Query 3: View All Courses
-- Description: Lists all courses with their details
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    c.Description,
    d.DepartmentName,
    COUNT(DISTINCT sec.SectionID) AS TotalSections,
    COUNT(DISTINCT prereq.PrerequisiteID) AS PrerequisiteCount
FROM 
    COURSE c
    JOIN DEPARTMENT d ON c.DepartmentID = d.DepartmentID
    LEFT JOIN SECTION sec ON c.CourseID = sec.CourseID
    LEFT JOIN PREREQUISITE prereq ON c.CourseID = prereq.CourseID
GROUP BY 
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    c.Description,
    d.DepartmentName
ORDER BY 
    c.CourseID;

-- ============================================
-- Query 4: View All Departments
-- Description: Lists all departments
-- ============================================
SELECT 
    d.DepartmentID,
    d.DepartmentName,
    d.HeadOfDepartment,
    d.BuildingLocation,
    COUNT(DISTINCT st.StudentID) AS StudentCount,
    COUNT(DISTINCT f.FacultyID) AS FacultyCount,
    COUNT(DISTINCT c.CourseID) AS CourseCount
FROM 
    DEPARTMENT d
    LEFT JOIN STUDENT st ON d.DepartmentID = st.DepartmentID
    LEFT JOIN FACULTY f ON d.DepartmentID = f.DepartmentID
    LEFT JOIN COURSE c ON d.DepartmentID = c.DepartmentID
GROUP BY 
    d.DepartmentID,
    d.DepartmentName,
    d.HeadOfDepartment,
    d.BuildingLocation
ORDER BY 
    d.DepartmentID;

-- ============================================
-- Query 5: View All Sections
-- Description: Lists all course sections
-- ============================================
SELECT 
    sec.SectionID,
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    f.FacultyID,
    f.FirstName || ' ' || f.LastName AS FacultyName,
    sec.Semester,
    sec.Year,
    sec.Capacity,
    sec.EnrollmentCount,
    (sec.Capacity - sec.EnrollmentCount) AS AvailableSlots,
    ROUND(sec.EnrollmentCount * 100.0 / sec.Capacity, 2) AS EnrollmentPercentage
FROM 
    SECTION sec
    JOIN COURSE c ON sec.CourseID = c.CourseID
    LEFT JOIN FACULTY f ON sec.FacultyID = f.FacultyID
ORDER BY 
    sec.Year DESC, sec.Semester DESC, c.CourseID;

-- ============================================
-- Query 6: View All Enrollments
-- Description: Lists all student enrollments
-- ============================================
SELECT 
    e.EnrollmentID,
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    c.CourseID,
    c.CourseName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    e.EnrollmentDate,
    e.Status,
    e.ApprovalStatus,
    NVL(g.GradeValue, 'Not Graded') AS GradeValue
FROM 
    ENROLLMENT e
    JOIN STUDENT st ON e.StudentID = st.StudentID
    JOIN SECTION sec ON e.SectionID = sec.SectionID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
ORDER BY 
    e.EnrollmentDate DESC;

-- ============================================
-- Query 7: View Pending Enrollments
-- Description: Lists enrollments awaiting approval
-- ============================================
SELECT 
    e.EnrollmentID,
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    c.CourseID,
    c.CourseName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    e.EnrollmentDate,
    e.Status
FROM 
    ENROLLMENT e
    JOIN STUDENT st ON e.StudentID = st.StudentID
    JOIN SECTION sec ON e.SectionID = sec.SectionID
    JOIN COURSE c ON sec.CourseID = c.CourseID
WHERE 
    e.ApprovalStatus = 'PENDING'
ORDER BY 
    e.EnrollmentDate;

-- ============================================
-- Query 8: View Enrollment Statistics by Course
-- Description: Shows enrollment statistics grouped by course
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    d.DepartmentName,
    COUNT(DISTINCT sec.SectionID) AS TotalSections,
    SUM(sec.Capacity) AS TotalCapacity,
    SUM(sec.EnrollmentCount) AS TotalEnrollments,
    SUM(sec.Capacity - sec.EnrollmentCount) AS TotalAvailableSlots,
    ROUND(SUM(sec.EnrollmentCount) * 100.0 / SUM(sec.Capacity), 2) AS OverallEnrollmentPercentage
FROM 
    COURSE c
    JOIN DEPARTMENT d ON c.DepartmentID = d.DepartmentID
    LEFT JOIN SECTION sec ON c.CourseID = sec.CourseID
GROUP BY 
    c.CourseID,
    c.CourseName,
    d.DepartmentName
ORDER BY 
    TotalEnrollments DESC;

-- ============================================
-- Query 9: View Enrollment Statistics by Department
-- Description: Shows enrollment statistics grouped by department
-- ============================================
SELECT 
    d.DepartmentID,
    d.DepartmentName,
    COUNT(DISTINCT st.StudentID) AS StudentCount,
    COUNT(DISTINCT c.CourseID) AS CourseCount,
    COUNT(DISTINCT sec.SectionID) AS SectionCount,
    SUM(sec.Capacity) AS TotalCapacity,
    SUM(sec.EnrollmentCount) AS TotalEnrollments
FROM 
    DEPARTMENT d
    LEFT JOIN STUDENT st ON d.DepartmentID = st.DepartmentID
    LEFT JOIN COURSE c ON d.DepartmentID = c.DepartmentID
    LEFT JOIN SECTION sec ON c.CourseID = sec.CourseID
GROUP BY 
    d.DepartmentID,
    d.DepartmentName
ORDER BY 
    d.DepartmentID;

-- ============================================
-- Query 10: View All Prerequisites
-- Description: Lists all course prerequisites
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName AS CourseName,
    prereq.PrerequisiteID,
    prereq_course.CourseName AS PrerequisiteName,
    prereq.MinGrade AS RequiredMinGrade
FROM 
    COURSE c
    JOIN PREREQUISITE prereq ON c.CourseID = prereq.CourseID
    JOIN COURSE prereq_course ON prereq.PrerequisiteID = prereq_course.CourseID
ORDER BY 
    c.CourseID, prereq.PrerequisiteID;

-- ============================================
-- Query 11: View Course Prerequisites (Using View)
-- Description: Uses predefined view to show prerequisites
-- ============================================
SELECT 
    CourseID,
    CourseName,
    PrerequisiteID,
    PrerequisiteName,
    RequiredMinGrade
FROM 
    V_COURSE_PREREQUISITES
WHERE 
    PrerequisiteID IS NOT NULL
ORDER BY 
    CourseID, PrerequisiteID;

-- ============================================
-- Query 12: Add New Course
-- Description: Example SQL for adding a new course (Admin function)
-- ============================================
-- INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID, Description)
-- VALUES ('CS3002', 'Computer Networks', 3, 'DEPT0001', 'Network protocols, architecture, and security');

-- ============================================
-- Query 13: Add New Faculty Member
-- Description: Example SQL for adding a new faculty member
-- ============================================
-- INSERT INTO FACULTY (FacultyID, FirstName, LastName, Email, PhoneNumber, DepartmentID, Designation)
-- VALUES ('FAC0006', 'Dr. John', 'Smith', 'john.smith@university.edu', '021-6789012', 'DEPT0001', 'Assistant Professor');

-- ============================================
-- Query 14: Add New Student
-- Description: Example SQL for adding a new student
-- ============================================
-- INSERT INTO STUDENT (StudentID, FirstName, LastName, Email, DateOfBirth, PhoneNumber, AdmissionDate, DepartmentID)
-- VALUES ('23K-0789', 'Ahmed', 'Khan', 'ahmed.khan@university.edu', DATE '2005-08-15', '0300-6789012', DATE '2023-09-01', 'DEPT0001');

-- ============================================
-- Query 15: Add New Section
-- Description: Example SQL for adding a new section
-- ============================================
-- INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, EnrollmentCount)
-- VALUES ('SEC0008', 'CS3002', 'FAC0006', 'SPRING', 2025, 30, 0);

-- ============================================
-- Query 16: Add Prerequisite
-- Description: Example SQL for adding a prerequisite
-- ============================================
-- INSERT INTO PREREQUISITE (CourseID, PrerequisiteID, MinGrade)
-- VALUES ('CS3002', 'CS2001', 'C');

-- ============================================
-- Query 17: Update Course Information
-- Description: Example SQL for updating course details
-- ============================================
-- UPDATE COURSE
-- SET CreditHours = 4,
--     Description = 'Updated course description'
-- WHERE CourseID = 'CS1001';

-- ============================================
-- Query 18: Update Faculty Information
-- Description: Example SQL for updating faculty details
-- ============================================
-- UPDATE FACULTY
-- SET Designation = 'Professor',
--     PhoneNumber = '021-9999999'
-- WHERE FacultyID = 'FAC0001';

-- ============================================
-- Query 19: Approve All Pending Enrollments
-- Description: Approves all pending enrollments (Admin action)
-- ============================================
-- UPDATE ENROLLMENT
-- SET ApprovalStatus = 'APPROVED'
-- WHERE ApprovalStatus = 'PENDING';

-- ============================================
-- Query 20: View Enrollment Statistics (Using View)
-- Description: Uses predefined view to show enrollment statistics
-- ============================================
SELECT 
    CourseID,
    CourseName,
    SectionID,
    Semester,
    Year,
    Capacity,
    CurrentEnrollments,
    AvailableSlots,
    EnrollmentPercentage
FROM 
    V_ENROLLMENT_STATISTICS
ORDER BY 
    Year DESC, Semester DESC, CourseID;

-- ============================================
-- Query 21: View Student GPA Summary (Using View)
-- Description: Uses predefined view to show student GPA summary
-- ============================================
SELECT 
    StudentID,
    StudentName,
    DepartmentName,
    CGPA,
    TotalCredits,
    CoursesCompleted,
    CoursesInProgress
FROM 
    V_STUDENT_GPA_SUMMARY
ORDER BY 
    CGPA DESC NULLS LAST;

-- ============================================
-- Query 22: Delete Course (with CASCADE)
-- Description: Example SQL for deleting a course
-- Note: This will cascade delete related records
-- ============================================
-- DELETE FROM COURSE WHERE CourseID = 'CS4001';

-- ============================================
-- Query 23: View Faculty Course Assignments (Using View)
-- Description: Uses predefined view to show faculty assignments
-- ============================================
SELECT 
    FacultyID,
    FacultyName,
    Designation,
    DepartmentName,
    CourseID,
    CourseName,
    SectionID,
    Semester,
    Year,
    Capacity,
    EnrollmentCount,
    AvailableSlots
FROM 
    V_FACULTY_COURSE_ASSIGNMENTS
ORDER BY 
    FacultyID, Year DESC, Semester DESC;

-- ============================================
-- Query 24: View System-Wide Statistics
-- Description: Overall statistics for the entire system
-- ============================================
SELECT 
    'Total Students' AS Metric,
    COUNT(*) AS Count
FROM STUDENT
UNION ALL
SELECT 
    'Total Faculty',
    COUNT(*)
FROM FACULTY
UNION ALL
SELECT 
    'Total Courses',
    COUNT(*)
FROM COURSE
UNION ALL
SELECT 
    'Total Sections',
    COUNT(*)
FROM SECTION
UNION ALL
SELECT 
    'Total Enrollments',
    COUNT(*)
FROM ENROLLMENT
UNION ALL
SELECT 
    'Pending Enrollments',
    COUNT(*)
FROM ENROLLMENT
WHERE ApprovalStatus = 'PENDING'
UNION ALL
SELECT 
    'Total Departments',
    COUNT(*)
FROM DEPARTMENT;

-- ============================================
-- Query 25: Generate Comprehensive Report
-- Description: Comprehensive system report
-- ============================================
SELECT 
    'DEPARTMENT' AS EntityType,
    d.DepartmentID AS ID,
    d.DepartmentName AS Name,
    TO_CHAR(NULL) AS AdditionalInfo
FROM DEPARTMENT d
UNION ALL
SELECT 
    'STUDENT',
    st.StudentID,
    st.FirstName || ' ' || st.LastName,
    d.DepartmentName
FROM STUDENT st
JOIN DEPARTMENT d ON st.DepartmentID = d.DepartmentID
UNION ALL
SELECT 
    'FACULTY',
    f.FacultyID,
    f.FirstName || ' ' || f.LastName,
    f.Designation
FROM FACULTY f
UNION ALL
SELECT 
    'COURSE',
    c.CourseID,
    c.CourseName,
    TO_CHAR(c.CreditHours) || ' Credits'
FROM COURSE c
ORDER BY EntityType, ID;

-- ============================================
-- Admin Queries Complete
-- ============================================

