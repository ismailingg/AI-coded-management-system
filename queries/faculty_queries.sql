-- ============================================
-- University Course Registration & Transcript System
-- Faculty Function Queries
-- Created by: Syed Ismail Ahmed (23K-0610)
-- Date: 2024
-- ============================================

-- ============================================
-- Query 1: View Faculty's Assigned Courses
-- Description: Lists all courses assigned to a faculty member
-- ============================================
SELECT 
    f.FacultyID,
    f.FirstName || ' ' || f.LastName AS FacultyName,
    f.Designation,
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    sec.Capacity,
    sec.EnrollmentCount,
    (sec.Capacity - sec.EnrollmentCount) AS AvailableSlots
FROM 
    FACULTY f
    JOIN SECTION sec ON f.FacultyID = sec.FacultyID
    JOIN COURSE c ON sec.CourseID = c.CourseID
WHERE 
    f.FacultyID = 'FAC0001'  -- Replace with faculty ID
ORDER BY 
    sec.Year DESC, sec.Semester DESC, c.CourseID;

-- ============================================
-- Query 2: View Students Enrolled in a Section
-- Description: Lists all students enrolled in a specific section
-- ============================================
SELECT 
    e.EnrollmentID,
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    st.Email AS StudentEmail,
    e.EnrollmentDate,
    e.Status AS EnrollmentStatus,
    e.ApprovalStatus,
    NVL(g.GradeValue, 'Not Graded') AS GradeValue,
    NVL(g.Points, 0) AS Points
FROM 
    ENROLLMENT e
    JOIN STUDENT st ON e.StudentID = st.StudentID
    JOIN SECTION sec ON e.SectionID = sec.SectionID
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    sec.SectionID = 'SEC0001'  -- Replace with section ID
    AND e.Status IN ('ENROLLED', 'COMPLETED')
ORDER BY 
    st.LastName, st.FirstName;

-- ============================================
-- Query 3: View All Students for Faculty's Courses
-- Description: Lists all students across all courses taught by faculty
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    st.Email AS StudentEmail,
    e.EnrollmentDate,
    e.Status,
    NVL(g.GradeValue, 'Not Graded') AS GradeValue,
    NVL(g.Points, 0) AS Points
FROM 
    FACULTY f
    JOIN SECTION sec ON f.FacultyID = sec.FacultyID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    JOIN ENROLLMENT e ON sec.SectionID = e.SectionID
    JOIN STUDENT st ON e.StudentID = st.StudentID
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    f.FacultyID = 'FAC0001'  -- Replace with faculty ID
    AND e.Status IN ('ENROLLED', 'COMPLETED')
ORDER BY 
    sec.Year DESC, sec.Semester DESC, c.CourseID, st.LastName;

-- ============================================
-- Query 4: View Ungraded Students
-- Description: Lists students who haven't been graded yet
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    e.EnrollmentID,
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    st.Email AS StudentEmail,
    e.EnrollmentDate
FROM 
    FACULTY f
    JOIN SECTION sec ON f.FacultyID = sec.FacultyID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    JOIN ENROLLMENT e ON sec.SectionID = e.SectionID
    JOIN STUDENT st ON e.StudentID = st.StudentID
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    f.FacultyID = 'FAC0001'  -- Replace with faculty ID
    AND e.Status IN ('ENROLLED', 'COMPLETED')
    AND g.GradeID IS NULL
ORDER BY 
    sec.Year DESC, sec.Semester DESC, c.CourseID, st.LastName;

-- ============================================
-- Query 5: View Graded Students
-- Description: Lists all students with grades assigned
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    g.GradeValue,
    g.Points,
    g.AssignmentDate AS GradeDate
FROM 
    FACULTY f
    JOIN SECTION sec ON f.FacultyID = sec.FacultyID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    JOIN ENROLLMENT e ON sec.SectionID = e.SectionID
    JOIN STUDENT st ON e.StudentID = st.StudentID
    JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    f.FacultyID = 'FAC0001'  -- Replace with faculty ID
ORDER BY 
    sec.Year DESC, sec.Semester DESC, c.CourseID, g.Points DESC;

-- ============================================
-- Query 6: Calculate Grade Distribution for a Section
-- Description: Shows grade distribution statistics
-- ============================================
SELECT 
    sec.SectionID,
    c.CourseID,
    c.CourseName,
    g.GradeValue,
    COUNT(*) AS Count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ENROLLMENT e2 
                               JOIN GRADE g2 ON e2.EnrollmentID = g2.EnrollmentID 
                               WHERE e2.SectionID = sec.SectionID), 2) AS Percentage
FROM 
    SECTION sec
    JOIN COURSE c ON sec.CourseID = c.CourseID
    JOIN ENROLLMENT e ON sec.SectionID = e.SectionID
    JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    sec.SectionID = 'SEC0001'  -- Replace with section ID
    AND e.Status IN ('ENROLLED', 'COMPLETED')
    AND g.GradeValue NOT IN ('W', 'I')
GROUP BY 
    sec.SectionID, c.CourseID, c.CourseName, g.GradeValue
ORDER BY 
    g.Points DESC;

-- ============================================
-- Query 7: View Average Grade for Section
-- Description: Calculates average grade points for a section
-- ============================================
SELECT 
    sec.SectionID,
    c.CourseID,
    c.CourseName,
    COUNT(DISTINCT e.StudentID) AS TotalStudents,
    COUNT(g.GradeID) AS GradedStudents,
    ROUND(AVG(g.Points), 2) AS AverageGradePoints,
    MIN(g.Points) AS MinimumGradePoints,
    MAX(g.Points) AS MaximumGradePoints
FROM 
    SECTION sec
    JOIN COURSE c ON sec.CourseID = c.CourseID
    LEFT JOIN ENROLLMENT e ON sec.SectionID = e.SectionID
        AND e.Status IN ('ENROLLED', 'COMPLETED')
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
        AND g.GradeValue NOT IN ('W', 'I')
WHERE 
    sec.SectionID = 'SEC0001'  -- Replace with section ID
GROUP BY 
    sec.SectionID, c.CourseID, c.CourseName;

-- ============================================
-- Query 8: View Student's Grade History in Faculty's Courses
-- Description: Shows a specific student's grades across all courses taught by faculty
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    g.GradeValue,
    g.Points,
    g.AssignmentDate AS GradeDate
FROM 
    FACULTY f
    JOIN SECTION sec ON f.FacultyID = sec.FacultyID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    JOIN ENROLLMENT e ON sec.SectionID = e.SectionID
    JOIN STUDENT st ON e.StudentID = st.StudentID
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    f.FacultyID = 'FAC0001'  -- Replace with faculty ID
    AND st.StudentID = '23K-0610'  -- Replace with student ID
    AND e.Status IN ('ENROLLED', 'COMPLETED')
ORDER BY 
    sec.Year DESC, sec.Semester DESC;

-- ============================================
-- Query 9: View Enrollment Statistics for Faculty's Sections
-- Description: Shows enrollment statistics across all sections
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    sec.Capacity,
    COUNT(DISTINCT e.EnrollmentID) AS CurrentEnrollments,
    (sec.Capacity - COUNT(DISTINCT e.EnrollmentID)) AS AvailableSlots,
    ROUND(COUNT(DISTINCT e.EnrollmentID) * 100.0 / sec.Capacity, 2) AS EnrollmentPercentage,
    COUNT(g.GradeID) AS GradedStudents
FROM 
    FACULTY f
    JOIN SECTION sec ON f.FacultyID = sec.FacultyID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    LEFT JOIN ENROLLMENT e ON sec.SectionID = e.SectionID
        AND e.Status = 'ENROLLED'
        AND e.ApprovalStatus = 'APPROVED'
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    f.FacultyID = 'FAC0001'  -- Replace with faculty ID
GROUP BY 
    c.CourseID, c.CourseName, sec.SectionID, sec.Semester, sec.Year, sec.Capacity
ORDER BY 
    sec.Year DESC, sec.Semester DESC, c.CourseID;

-- ============================================
-- Query 10: View Faculty Course Assignments (Using View)
-- Description: Uses predefined view to show faculty assignments
-- ============================================
SELECT 
    FacultyID,
    FacultyName,
    Designation,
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
WHERE 
    FacultyID = 'FAC0001'  -- Replace with faculty ID
ORDER BY 
    Year DESC, Semester DESC;

-- ============================================
-- Query 11: Update Grade for Student
-- Description: Update grade for a specific enrollment (Example SQL for reference)
-- Note: Use ASSIGN_GRADE procedure instead for actual updates
-- ============================================
-- UPDATE GRADE
-- SET GradeValue = 'A',
--     Points = 4.0,
--     AssignmentDate = SYSDATE
-- WHERE EnrollmentID = (
--     SELECT e.EnrollmentID
--     FROM ENROLLMENT e
--     JOIN SECTION sec ON e.SectionID = sec.SectionID
--     WHERE e.StudentID = '23K-0610'  -- Replace with student ID
--       AND sec.SectionID = 'SEC0001'  -- Replace with section ID
-- );

-- Or use the stored procedure:
-- EXEC ASSIGN_GRADE(enrollment_id, 'A', 4.0);

-- ============================================
-- Query 12: View Students Eligible for Final Grades
-- Description: Lists students who have completed course but not yet graded
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    e.EnrollmentID,
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    st.Email AS StudentEmail,
    e.EnrollmentDate
FROM 
    FACULTY f
    JOIN SECTION sec ON f.FacultyID = sec.FacultyID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    JOIN ENROLLMENT e ON sec.SectionID = e.SectionID
    JOIN STUDENT st ON e.StudentID = st.StudentID
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    f.FacultyID = 'FAC0001'  -- Replace with faculty ID
    AND e.Status = 'COMPLETED'
    AND e.ApprovalStatus = 'APPROVED'
    AND g.GradeID IS NULL
ORDER BY 
    sec.Year DESC, sec.Semester DESC, c.CourseID, st.LastName;

-- ============================================
-- Query 13: View Course Roster with Contact Information
-- Description: Complete roster with student contact information
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    st.Email AS StudentEmail,
    st.PhoneNumber AS StudentPhone,
    e.EnrollmentDate,
    e.Status,
    NVL(g.GradeValue, 'Not Graded') AS GradeValue
FROM 
    FACULTY f
    JOIN SECTION sec ON f.FacultyID = sec.FacultyID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    JOIN ENROLLMENT e ON sec.SectionID = e.SectionID
    JOIN STUDENT st ON e.StudentID = st.StudentID
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    f.FacultyID = 'FAC0001'  -- Replace with faculty ID
    AND sec.SectionID = 'SEC0001'  -- Replace with section ID
    AND e.Status IN ('ENROLLED', 'COMPLETED')
ORDER BY 
    st.LastName, st.FirstName;

-- ============================================
-- Faculty Queries Complete
-- ============================================

