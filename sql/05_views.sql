-- ============================================
-- University Course Registration & Transcript System
-- Views for Transcript Generation
-- Created by: Eman Iftikhar (23K-0518)
-- Date: 2024
-- ============================================

-- ============================================
-- View 1: Student Transcript View
-- Description: Comprehensive view showing student transcript with all details
-- ============================================
CREATE OR REPLACE VIEW V_STUDENT_TRANSCRIPT AS
SELECT 
    s.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    st.Email AS StudentEmail,
    sec.Semester,
    sec.Year,
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    d.DepartmentName,
    sec.SectionID,
    f.FacultyID,
    f.FirstName || ' ' || f.LastName AS FacultyName,
    e.EnrollmentDate,
    e.Status AS EnrollmentStatus,
    NVL(g.GradeValue, '-') AS GradeValue,
    NVL(g.Points, 0) AS Points,
    g.AssignmentDate AS GradeDate,
    CALCULATE_SEMESTER_GPA(s.StudentID, sec.Semester, sec.Year) AS SemesterGPA
FROM 
    (SELECT DISTINCT StudentID FROM ENROLLMENT) s
    CROSS JOIN ENROLLMENT e
    JOIN STUDENT st ON e.StudentID = st.StudentID
    JOIN SECTION sec ON e.SectionID = sec.SectionID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    JOIN DEPARTMENT d ON c.DepartmentID = d.DepartmentID
    LEFT JOIN FACULTY f ON sec.FacultyID = f.FacultyID
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    s.StudentID = e.StudentID
    AND e.Status IN ('ENROLLED', 'COMPLETED')
ORDER BY 
    s.StudentID, sec.Year DESC, sec.Semester DESC, c.CourseID;

-- ============================================
-- View 2: Student Course History View
-- Description: Simplified view showing student's course history
-- ============================================
CREATE OR REPLACE VIEW V_STUDENT_COURSE_HISTORY AS
SELECT 
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    sec.Semester,
    sec.Year,
    NVL(g.GradeValue, 'In Progress') AS GradeValue,
    NVL(g.Points, 0) AS Points,
    e.Status,
    e.EnrollmentDate
FROM 
    ENROLLMENT e
    JOIN STUDENT st ON e.StudentID = st.StudentID
    JOIN SECTION sec ON e.SectionID = sec.SectionID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE 
    e.Status IN ('ENROLLED', 'COMPLETED')
ORDER BY 
    st.StudentID, sec.Year DESC, sec.Semester DESC;

-- ============================================
-- View 3: Current Semester Enrollments View
-- Description: Shows current semester enrollments for all students
-- ============================================
CREATE OR REPLACE VIEW V_CURRENT_ENROLLMENTS AS
SELECT 
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    f.FirstName || ' ' || f.LastName AS FacultyName,
    e.EnrollmentDate,
    e.ApprovalStatus,
    sec.EnrollmentCount || '/' || sec.Capacity AS EnrollmentInfo
FROM 
    ENROLLMENT e
    JOIN STUDENT st ON e.StudentID = st.StudentID
    JOIN SECTION sec ON e.SectionID = sec.SectionID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    LEFT JOIN FACULTY f ON sec.FacultyID = f.FacultyID
WHERE 
    e.Status = 'ENROLLED'
    AND sec.Semester = (
        CASE 
            WHEN EXTRACT(MONTH FROM SYSDATE) BETWEEN 1 AND 4 THEN 'SPRING'
            WHEN EXTRACT(MONTH FROM SYSDATE) BETWEEN 5 AND 8 THEN 'SUMMER'
            ELSE 'FALL'
        END
    )
    AND sec.Year = EXTRACT(YEAR FROM SYSDATE)
ORDER BY 
    st.StudentID, c.CourseID;

-- ============================================
-- View 4: Student GPA Summary View
-- Description: Shows GPA summary for each student including CGPA
-- ============================================
CREATE OR REPLACE VIEW V_STUDENT_GPA_SUMMARY AS
SELECT 
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    st.DepartmentID,
    d.DepartmentName,
    CALCULATE_CGPA(st.StudentID) AS CGPA,
    GET_TOTAL_CREDITS(st.StudentID) AS TotalCredits,
    COUNT(DISTINCT CASE WHEN e.Status = 'COMPLETED' THEN e.EnrollmentID END) AS CoursesCompleted,
    COUNT(DISTINCT CASE WHEN e.Status = 'ENROLLED' THEN e.EnrollmentID END) AS CoursesInProgress
FROM 
    STUDENT st
    JOIN DEPARTMENT d ON st.DepartmentID = d.DepartmentID
    LEFT JOIN ENROLLMENT e ON st.StudentID = e.StudentID
GROUP BY 
    st.StudentID,
    st.FirstName || ' ' || st.LastName,
    st.DepartmentID,
    d.DepartmentName;

-- ============================================
-- View 5: Course Prerequisites View
-- Description: Shows all prerequisites for each course
-- ============================================
CREATE OR REPLACE VIEW V_COURSE_PREREQUISITES AS
SELECT 
    c.CourseID,
    c.CourseName,
    c.CreditHours,
    prereq.PrerequisiteID,
    prereq_course.CourseName AS PrerequisiteName,
    prereq.MinGrade AS RequiredMinGrade
FROM 
    COURSE c
    LEFT JOIN PREREQUISITE prereq ON c.CourseID = prereq.CourseID
    LEFT JOIN COURSE prereq_course ON prereq.PrerequisiteID = prereq_course.CourseID
ORDER BY 
    c.CourseID, prereq.PrerequisiteID;

-- ============================================
-- View 6: Faculty Course Assignments View
-- Description: Shows courses assigned to each faculty member
-- ============================================
CREATE OR REPLACE VIEW V_FACULTY_COURSE_ASSIGNMENTS AS
SELECT 
    f.FacultyID,
    f.FirstName || ' ' || f.LastName AS FacultyName,
    f.Designation,
    d.DepartmentName,
    sec.SectionID,
    c.CourseID,
    c.CourseName,
    sec.Semester,
    sec.Year,
    sec.Capacity,
    sec.EnrollmentCount,
    (sec.Capacity - sec.EnrollmentCount) AS AvailableSlots
FROM 
    FACULTY f
    JOIN DEPARTMENT d ON f.DepartmentID = d.DepartmentID
    JOIN SECTION sec ON f.FacultyID = sec.FacultyID
    JOIN COURSE c ON sec.CourseID = c.CourseID
ORDER BY 
    f.FacultyID, sec.Year DESC, sec.Semester DESC;

-- ============================================
-- View 7: Enrollment Statistics View
-- Description: Shows enrollment statistics by course and section
-- ============================================
CREATE OR REPLACE VIEW V_ENROLLMENT_STATISTICS AS
SELECT 
    c.CourseID,
    c.CourseName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    sec.Capacity,
    COUNT(e.EnrollmentID) AS CurrentEnrollments,
    sec.Capacity - COUNT(e.EnrollmentID) AS AvailableSlots,
    ROUND((COUNT(e.EnrollmentID) / sec.Capacity) * 100, 2) AS EnrollmentPercentage
FROM 
    COURSE c
    JOIN SECTION sec ON c.CourseID = sec.CourseID
    LEFT JOIN ENROLLMENT e ON sec.SectionID = e.SectionID 
        AND e.Status = 'ENROLLED' 
        AND e.ApprovalStatus = 'APPROVED'
GROUP BY 
    c.CourseID,
    c.CourseName,
    sec.SectionID,
    sec.Semester,
    sec.Year,
    sec.Capacity
ORDER BY 
    sec.Year DESC, sec.Semester DESC, c.CourseID;

-- ============================================
-- View 8: Student Prerequisites Status View
-- Description: Shows which prerequisites a student has completed for each course
-- ============================================
CREATE OR REPLACE VIEW V_STUDENT_PREREQUISITE_STATUS AS
SELECT 
    st.StudentID,
    st.FirstName || ' ' || st.LastName AS StudentName,
    c.CourseID AS TargetCourse,
    c.CourseName AS TargetCourseName,
    prereq.PrerequisiteID,
    prereq_course.CourseName AS PrerequisiteName,
    prereq.MinGrade AS RequiredMinGrade,
    CASE 
        WHEN completed_grade.GradeValue IS NOT NULL THEN 'COMPLETED'
        ELSE 'NOT COMPLETED'
    END AS PrerequisiteStatus,
    completed_grade.GradeValue AS ActualGrade,
    completed_grade.Points AS ActualPoints
FROM 
    STUDENT st
    CROSS JOIN COURSE c
    JOIN PREREQUISITE prereq ON c.CourseID = prereq.CourseID
    JOIN COURSE prereq_course ON prereq.PrerequisiteID = prereq_course.CourseID
    LEFT JOIN ENROLLMENT e ON st.StudentID = e.StudentID
        AND e.Status = 'COMPLETED'
    LEFT JOIN SECTION sec ON e.SectionID = sec.SectionID
        AND sec.CourseID = prereq.PrerequisiteID
    LEFT JOIN GRADE completed_grade ON e.EnrollmentID = completed_grade.EnrollmentID
ORDER BY 
    st.StudentID, c.CourseID, prereq.PrerequisiteID;

-- ============================================
-- Views Creation Complete
-- ============================================
-- Summary of Views:
-- 1. V_STUDENT_TRANSCRIPT: Comprehensive transcript view with GPA
-- 2. V_STUDENT_COURSE_HISTORY: Simplified course history
-- 3. V_CURRENT_ENROLLMENTS: Current semester enrollments
-- 4. V_STUDENT_GPA_SUMMARY: GPA and credit summary per student
-- 5. V_COURSE_PREREQUISITES: Course prerequisites mapping
-- 6. V_FACULTY_COURSE_ASSIGNMENTS: Faculty course assignments
-- 7. V_ENROLLMENT_STATISTICS: Enrollment statistics by course/section
-- 8. V_STUDENT_PREREQUISITE_STATUS: Student prerequisite completion status
-- ============================================

