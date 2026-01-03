-- ============================================
-- University Course Registration & Transcript System
-- Student Function Queries
-- Date: 2024
-- ============================================

-- ============================================
-- Query 1: View Available Courses for Registration
-- Description: Lists all available courses that student can register for
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    c.Description,
    d.DepartmentName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    sec.Capacity,
    sec.EnrollmentCount,
    (sec.Capacity - sec.EnrollmentCount) AS AvailableSlots,
    f.FirstName || ' ' || f.LastName AS FacultyName
FROM 
    COURSE c
    JOIN DEPARTMENT d ON c.DepartmentID = d.DepartmentID
    JOIN SECTION sec ON c.CourseID = sec.CourseID
    LEFT JOIN FACULTY f ON sec.FacultyID = f.FacultyID
WHERE 
    sec.Semester = 'FALL'  -- Replace with current semester
    AND sec.Year = 2024     -- Replace with current year
    AND sec.Capacity > sec.EnrollmentCount
ORDER BY 
    c.CourseID, sec.SectionID;

-- ============================================
-- Query 2: Check Prerequisites for a Course
-- Description: Shows prerequisites for a specific course
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    prereq.PrerequisiteID,
    prereq_course.CourseName AS PrerequisiteName,
    prereq.MinGrade AS RequiredMinGrade
FROM 
    COURSE c
    LEFT JOIN PREREQUISITE prereq ON c.CourseID = prereq.CourseID
    LEFT JOIN COURSE prereq_course ON prereq.PrerequisiteID = prereq_course.CourseID
WHERE 
    c.CourseID = 'CS2001'  -- Replace with desired course ID
ORDER BY 
    prereq.PrerequisiteID;

-- ============================================
-- Query 3: View Student's Prerequisite Completion Status
-- Description: Shows which prerequisites a student has completed
-- ============================================
SELECT 
    c.CourseID AS TargetCourse,
    c.CourseName AS TargetCourseName,
    prereq.PrerequisiteID,
    prereq_course.CourseName AS PrerequisiteName,
    prereq.MinGrade AS RequiredMinGrade,
    CASE 
        WHEN completed_grade.GradeValue IS NOT NULL THEN 'COMPLETED'
        ELSE 'NOT COMPLETED'
    END AS Status,
    completed_grade.GradeValue AS CompletedGrade,
    completed_grade.Points AS CompletedPoints
FROM 
    COURSE c
    JOIN PREREQUISITE prereq ON c.CourseID = prereq.CourseID
    JOIN COURSE prereq_course ON prereq.PrerequisiteID = prereq_course.CourseID
    LEFT JOIN ENROLLMENT e ON e.StudentID = '23K-0610'  -- Replace with student ID
        AND e.Status = 'COMPLETED'
    LEFT JOIN SECTION sec ON e.SectionID = sec.SectionID
        AND sec.CourseID = prereq.PrerequisiteID
    LEFT JOIN GRADE completed_grade ON e.EnrollmentID = completed_grade.EnrollmentID
WHERE 
    c.CourseID = 'CS2001'  -- Replace with desired course ID
ORDER BY 
    prereq.PrerequisiteID;

-- ============================================
-- Query 4: View Student's Current Enrollments
-- Description: Lists all currently enrolled courses
-- ============================================
SELECT 
    e.EnrollmentID,
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    f.FirstName || ' ' || f.LastName AS FacultyName,
    e.EnrollmentDate,
    e.Status,
    e.ApprovalStatus
FROM 
    ENROLLMENT e
    JOIN SECTION sec ON e.SectionID = sec.SectionID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    LEFT JOIN FACULTY f ON sec.FacultyID = f.FacultyID
WHERE 
    e.StudentID = '23K-0610'  -- Replace with student ID
    AND e.Status = 'ENROLLED'
ORDER BY 
    sec.Year DESC, sec.Semester DESC, c.CourseID;

-- ============================================
-- Query 5: View Student's Grades for Current Semester
-- Description: Shows grades for all enrolled courses in current semester
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    g.GradeValue,
    g.Points,
    g.AssignmentDate AS GradeDate
FROM 
    ENROLLMENT e
    JOIN SECTION sec ON e.SectionID = sec.SectionID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    e.StudentID = '23K-0610'  -- Replace with student ID
    AND sec.Semester = 'FALL'  -- Replace with current semester
    AND sec.Year = 2024        -- Replace with current year
    AND e.Status IN ('ENROLLED', 'COMPLETED')
ORDER BY 
    c.CourseID;

-- ============================================
-- Query 6: View Complete Transcript
-- Description: Displays complete academic transcript using view
-- ============================================
SELECT 
    StudentID,
    StudentName,
    Semester,
    Year,
    CourseID,
    CourseName,
    CreditHours,
    GradeValue,
    Points,
    SemesterGPA
FROM 
    V_STUDENT_TRANSCRIPT
WHERE 
    StudentID = '23K-0610'  -- Replace with student ID
ORDER BY 
    Year DESC, Semester DESC, CourseID;

-- ============================================
-- Query 7: Calculate Semester GPA
-- Description: Calculates GPA for a specific semester
-- ============================================
SELECT 
    '23K-0610' AS StudentID,  -- Replace with student ID
    'FALL' AS Semester,        -- Replace with semester
    2024 AS Year,              -- Replace with year
    CALCULATE_SEMESTER_GPA('23K-0610', 'FALL', 2024) AS SemesterGPA
FROM DUAL;

-- ============================================
-- Query 8: Calculate CGPA
-- Description: Calculates cumulative GPA
-- ============================================
SELECT 
    '23K-0610' AS StudentID,  -- Replace with student ID
    CALCULATE_CGPA('23K-0610') AS CGPA,
    GET_TOTAL_CREDITS('23K-0610') AS TotalCredits
FROM DUAL;

-- ============================================
-- Query 9: View Student's Course History
-- Description: Simplified view of all courses taken
-- ============================================
SELECT 
    StudentID,
    StudentName,
    CourseID,
    CourseName,
    CreditHours,
    Semester,
    Year,
    GradeValue,
    Points,
    Status
FROM 
    V_STUDENT_COURSE_HISTORY
WHERE 
    StudentID = '23K-0610'  -- Replace with student ID
ORDER BY 
    Year DESC, Semester DESC;

-- ============================================
-- Query 10: Check Enrollment Eligibility (Prerequisites Check)
-- Description: Determines if student can enroll in a course based on prerequisites
-- ============================================
WITH StudentPrereqStatus AS (
    SELECT 
        c.CourseID,
        prereq.PrerequisiteID,
        prereq.MinGrade AS RequiredMinGrade,
        CASE 
            WHEN completed_grade.GradeValue IS NOT NULL THEN 'COMPLETED'
            ELSE 'NOT COMPLETED'
        END AS Status,
        completed_grade.GradeValue AS ActualGrade
    FROM 
        COURSE c
        JOIN PREREQUISITE prereq ON c.CourseID = prereq.CourseID
        LEFT JOIN ENROLLMENT e ON e.StudentID = '23K-0610'  -- Replace with student ID
            AND e.Status = 'COMPLETED'
        LEFT JOIN SECTION sec ON e.SectionID = sec.SectionID
            AND sec.CourseID = prereq.PrerequisiteID
        LEFT JOIN GRADE completed_grade ON e.EnrollmentID = completed_grade.EnrollmentID
    WHERE 
        c.CourseID = 'CS2001'  -- Replace with desired course ID
)
SELECT 
    CourseID,
    COUNT(*) AS TotalPrerequisites,
    SUM(CASE WHEN Status = 'COMPLETED' THEN 1 ELSE 0 END) AS CompletedPrerequisites,
    CASE 
        WHEN COUNT(*) = SUM(CASE WHEN Status = 'COMPLETED' THEN 1 ELSE 0 END) 
        THEN 'ELIGIBLE'
        ELSE 'NOT ELIGIBLE'
    END AS EligibilityStatus
FROM 
    StudentPrereqStatus
GROUP BY 
    CourseID;

-- ============================================
-- Query 11: View Course Schedule
-- Description: Shows schedule of enrolled courses
-- ============================================
SELECT 
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    f.FirstName || ' ' || f.LastName AS FacultyName,
    f.Email AS FacultyEmail,
    e.EnrollmentDate
FROM 
    ENROLLMENT e
    JOIN SECTION sec ON e.SectionID = sec.SectionID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    LEFT JOIN FACULTY f ON sec.FacultyID = f.FacultyID
WHERE 
    e.StudentID = '23K-0610'  -- Replace with student ID
    AND e.Status = 'ENROLLED'
    AND e.ApprovalStatus = 'APPROVED'
ORDER BY 
    sec.Year, sec.Semester, c.CourseID;

-- ============================================
-- Query 12: View Student's Overall Academic Summary
-- Description: Summary of student's academic performance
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
WHERE 
    StudentID = '23K-0610';  -- Replace with student ID

-- ============================================
-- Query 13: Find Courses Available for Enrollment (With Prerequisites Check)
-- Description: Lists courses student can enroll in based on prerequisites
-- ============================================
SELECT DISTINCT
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    d.DepartmentName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    (sec.Capacity - sec.EnrollmentCount) AS AvailableSlots
FROM 
    COURSE c
    JOIN DEPARTMENT d ON c.DepartmentID = d.DepartmentID
    JOIN SECTION sec ON c.CourseID = sec.CourseID
    LEFT JOIN PREREQUISITE prereq ON c.CourseID = prereq.CourseID
    LEFT JOIN ENROLLMENT e_prereq ON e_prereq.StudentID = '23K-0610'  -- Replace with student ID
        AND e_prereq.Status = 'COMPLETED'
    LEFT JOIN SECTION sec_prereq ON e_prereq.SectionID = sec_prereq.SectionID
        AND sec_prereq.CourseID = prereq.PrerequisiteID
    LEFT JOIN GRADE g_prereq ON e_prereq.EnrollmentID = g_prereq.EnrollmentID
WHERE 
    sec.Semester = 'FALL'  -- Replace with current semester
    AND sec.Year = 2024     -- Replace with current year
    AND sec.Capacity > sec.EnrollmentCount
    AND (
        prereq.CourseID IS NULL  -- No prerequisites
        OR g_prereq.GradeValue IS NOT NULL  -- All prerequisites completed
    )
    AND c.CourseID NOT IN (
        SELECT DISTINCT sec_enrolled.CourseID
        FROM ENROLLMENT e_enrolled
        JOIN SECTION sec_enrolled ON e_enrolled.SectionID = sec_enrolled.SectionID
        WHERE e_enrolled.StudentID = '23K-0610'  -- Replace with student ID
            AND e_enrolled.Status = 'ENROLLED'
            AND sec_enrolled.Semester = 'FALL'   -- Replace with current semester
            AND sec_enrolled.Year = 2024         -- Replace with current year
    )
ORDER BY 
    c.CourseID;

-- ============================================
-- Student Queries Complete
-- ============================================

