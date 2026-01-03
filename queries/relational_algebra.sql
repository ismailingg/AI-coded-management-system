-- ============================================
-- University Course Registration & Transcript System
-- Relational Algebra Query Equivalents
-- Date: 2024
-- ============================================

-- ============================================
-- Relational Algebra Operations Demonstrated:
-- 1. Selection (σ)
-- 2. Projection (π)
-- 3. Join (⨝)
-- 4. Union (∪)
-- 5. Intersection (∩)
-- 6. Difference (-)
-- 7. Cartesian Product (×)
-- 8. Division (÷)
-- 9. Rename (ρ)
-- ============================================

-- ============================================
-- Operation 1: Selection (σ)
-- Relational Algebra: σ(condition)(Relation)
-- SQL Equivalent: SELECT with WHERE clause
-- ============================================

-- RA: σ(DepartmentID='DEPT0001')(STUDENT)
-- Select students from Computer Science department
SELECT *
FROM STUDENT
WHERE DepartmentID = 'DEPT0001';

-- RA: σ(CreditHours > 3)(COURSE)
-- Select courses with more than 3 credit hours
SELECT *
FROM COURSE
WHERE CreditHours > 3;

-- RA: σ(Status='ENROLLED' AND ApprovalStatus='APPROVED')(ENROLLMENT)
-- Select active approved enrollments
SELECT *
FROM ENROLLMENT
WHERE Status = 'ENROLLED' AND ApprovalStatus = 'APPROVED';

-- ============================================
-- Operation 2: Projection (π)
-- Relational Algebra: π(attributes)(Relation)
-- SQL Equivalent: SELECT specific columns
-- ============================================

-- RA: π(StudentID, FirstName, LastName)(STUDENT)
-- Project student names
SELECT StudentID, FirstName, LastName
FROM STUDENT;

-- RA: π(CourseID, CourseName, CreditHours)(COURSE)
-- Project course basic information
SELECT CourseID, CourseName, CreditHours
FROM COURSE;

-- RA: π(StudentID, CourseID)(ENROLLMENT ⨝ SECTION)
-- Project student-course pairs
SELECT DISTINCT e.StudentID, sec.CourseID
FROM ENROLLMENT e
JOIN SECTION sec ON e.SectionID = sec.SectionID;

-- ============================================
-- Operation 3: Join (⨝)
-- Relational Algebra: R ⨝(condition) S
-- SQL Equivalent: JOIN with ON clause
-- ============================================

-- RA: STUDENT ⨝(Student.DepartmentID = DEPARTMENT.DepartmentID) DEPARTMENT
-- Natural join: Student with Department
SELECT st.*, d.DepartmentName, d.HeadOfDepartment
FROM STUDENT st
JOIN DEPARTMENT d ON st.DepartmentID = d.DepartmentID;

-- RA: ENROLLMENT ⨝(Enrollment.SectionID = SECTION.SectionID) SECTION
-- Join: Enrollment with Section
SELECT e.*, sec.CourseID, sec.Semester, sec.Year
FROM ENROLLMENT e
JOIN SECTION sec ON e.SectionID = sec.SectionID;

-- RA: (ENROLLMENT ⨝ SECTION) ⨝ COURSE
-- Multiple joins: Enrollment with Section with Course
SELECT 
    e.EnrollmentID,
    e.StudentID,
    sec.SectionID,
    c.CourseID,
    c.CourseName,
    c.CreditHours
FROM ENROLLMENT e
JOIN SECTION sec ON e.SectionID = sec.SectionID
JOIN COURSE c ON sec.CourseID = c.CourseID;

-- RA: ENROLLMENT ⨝(Enrollment.StudentID = GRADE.StudentID) GRADE
-- Left outer join: All enrollments with grades (if exists)
SELECT 
    e.*,
    g.GradeValue,
    g.Points
FROM ENROLLMENT e
LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID;

-- ============================================
-- Operation 4: Union (∪)
-- Relational Algebra: R ∪ S
-- SQL Equivalent: UNION
-- ============================================

-- RA: π(Email)(STUDENT) ∪ π(Email)(FACULTY)
-- Union: All emails (students and faculty)
SELECT Email
FROM STUDENT
UNION
SELECT Email
FROM FACULTY;

-- RA: π(DepartmentID)(STUDENT) ∪ π(DepartmentID)(FACULTY) ∪ π(DepartmentID)(COURSE)
-- Union: All departments referenced
SELECT DepartmentID
FROM STUDENT
UNION
SELECT DepartmentID
FROM FACULTY
UNION
SELECT DepartmentID
FROM COURSE;

-- ============================================
-- Operation 5: Intersection (∩)
-- Relational Algebra: R ∩ S
-- SQL Equivalent: INTERSECT
-- ============================================

-- RA: π(DepartmentID)(STUDENT) ∩ π(DepartmentID)(FACULTY)
-- Intersection: Departments with both students and faculty
SELECT DepartmentID
FROM STUDENT
INTERSECT
SELECT DepartmentID
FROM FACULTY;

-- RA: π(CourseID)(SECTION) ∩ π(PrerequisiteID)(PREREQUISITE)
-- Intersection: Courses that are both offered and prerequisites
SELECT CourseID
FROM SECTION
INTERSECT
SELECT PrerequisiteID
FROM PREREQUISITE;

-- ============================================
-- Operation 6: Difference (-)
-- Relational Algebra: R - S
-- SQL Equivalent: MINUS or NOT EXISTS
-- ============================================

-- RA: π(DepartmentID)(DEPARTMENT) - π(DepartmentID)(STUDENT)
-- Difference: Departments without students
SELECT DepartmentID
FROM DEPARTMENT
MINUS
SELECT DepartmentID
FROM STUDENT;

-- RA: π(CourseID)(COURSE) - π(CourseID)(SECTION)
-- Difference: Courses without sections
SELECT CourseID
FROM COURSE
MINUS
SELECT DISTINCT CourseID
FROM SECTION;

-- ============================================
-- Operation 7: Cartesian Product (×)
-- Relational Algebra: R × S
-- SQL Equivalent: CROSS JOIN or no join condition
-- ============================================

-- RA: STUDENT × DEPARTMENT
-- Cartesian Product: All student-department combinations
SELECT *
FROM STUDENT
CROSS JOIN DEPARTMENT;

-- RA: COURSE × COURSE (for prerequisite pairs)
-- Cartesian Product: All course pairs (self-join)
SELECT 
    c1.CourseID AS Course1,
    c1.CourseName AS Course1Name,
    c2.CourseID AS Course2,
    c2.CourseName AS Course2Name
FROM COURSE c1
CROSS JOIN COURSE c2
WHERE c1.CourseID != c2.CourseID;

-- ============================================
-- Operation 8: Division (÷)
-- Relational Algebra: R ÷ S
-- SQL Equivalent: NOT EXISTS or ALL
-- ============================================

-- RA: Find students who have taken ALL courses in a set
-- (ENROLLMENT ⨝ SECTION) ÷ {CourseID='CS1001', CourseID='CS2001'}
-- Students who have taken both CS1001 and CS2001
SELECT DISTINCT e1.StudentID
FROM ENROLLMENT e1
JOIN SECTION sec1 ON e1.SectionID = sec1.SectionID
WHERE sec1.CourseID = 'CS1001'
  AND EXISTS (
      SELECT 1
      FROM ENROLLMENT e2
      JOIN SECTION sec2 ON e2.SectionID = sec2.SectionID
      WHERE e2.StudentID = e1.StudentID
        AND sec2.CourseID = 'CS2001'
        AND e2.Status = 'COMPLETED'
  )
  AND e1.Status = 'COMPLETED';

-- RA: Find courses that are prerequisites for ALL advanced courses
-- More complex division query
SELECT DISTINCT c.CourseID, c.CourseName
FROM COURSE c
WHERE NOT EXISTS (
    -- Courses that require prerequisites
    SELECT prereq.PrerequisiteID
    FROM PREREQUISITE prereq
    WHERE NOT EXISTS (
        -- Check if c.CourseID satisfies this prerequisite
        SELECT 1
        FROM PREREQUISITE p
        WHERE p.CourseID = prereq.CourseID
          AND p.PrerequisiteID = c.CourseID
    )
);

-- RA: Students enrolled in all sections of a course
-- Simplified division: Students in all sections of CS1001
SELECT e1.StudentID
FROM ENROLLMENT e1
JOIN SECTION sec1 ON e1.SectionID = sec1.SectionID
WHERE sec1.CourseID = 'CS1001'
  AND NOT EXISTS (
      SELECT 1
      FROM SECTION sec2
      WHERE sec2.CourseID = 'CS1001'
        AND NOT EXISTS (
            SELECT 1
            FROM ENROLLMENT e2
            WHERE e2.SectionID = sec2.SectionID
              AND e2.StudentID = e1.StudentID
        )
  );

-- ============================================
-- Operation 9: Rename (ρ)
-- Relational Algebra: ρ(new_name)(Relation) or ρ(A→B)(Relation)
-- SQL Equivalent: AS alias
-- ============================================

-- RA: ρ(StudentInfo)(STUDENT)
-- Rename table: Student renamed to StudentInfo
SELECT *
FROM STUDENT AS StudentInfo;

-- RA: ρ(StuID→StudentID)(STUDENT)
-- Rename attribute: StudentID renamed to StuID
SELECT StudentID AS StuID, FirstName, LastName
FROM STUDENT;

-- RA: ρ(DeptName→DepartmentName, HOD→HeadOfDepartment)(DEPARTMENT)
-- Rename multiple attributes
SELECT 
    DepartmentName AS DeptName,
    HeadOfDepartment AS HOD,
    BuildingLocation
FROM DEPARTMENT;

-- ============================================
-- Complex Relational Algebra Expressions
-- ============================================

-- RA: π(StudentID, CourseName)(σ(Points ≥ 3.5)(
--     (ENROLLMENT ⨝ SECTION) ⨝ (COURSE ⨝ GRADE)))
-- Complex: Students with A grades (points >= 3.5) with course names
SELECT DISTINCT
    e.StudentID,
    c.CourseName
FROM ENROLLMENT e
JOIN SECTION sec ON e.SectionID = sec.SectionID
JOIN COURSE c ON sec.CourseID = c.CourseID
JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE g.Points >= 3.5;

-- RA: π(DepartmentID, COUNT(StudentID))(STUDENT) grouped by DepartmentID
-- Grouping and aggregation
SELECT 
    DepartmentID,
    COUNT(StudentID) AS StudentCount
FROM STUDENT
GROUP BY DepartmentID;

-- RA: π(StudentID, AVG(Points))((ENROLLMENT ⨝ GRADE) grouped by StudentID)
-- Average GPA per student
SELECT 
    e.StudentID,
    ROUND(AVG(g.Points), 2) AS AverageGPA
FROM ENROLLMENT e
JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
WHERE g.GradeValue NOT IN ('W', 'I')
GROUP BY e.StudentID;

-- RA: σ(COUNT(EnrollmentID) > 10)(π(SectionID, COUNT(EnrollmentID))(
--     ENROLLMENT grouped by SectionID))
-- Sections with more than 10 enrollments
SELECT 
    SectionID,
    COUNT(EnrollmentID) AS EnrollmentCount
FROM ENROLLMENT
WHERE Status = 'ENROLLED'
GROUP BY SectionID
HAVING COUNT(EnrollmentID) > 10;

-- RA: Students who have taken CS1001 but not CS2001
-- (Difference operation)
SELECT DISTINCT e1.StudentID
FROM ENROLLMENT e1
JOIN SECTION sec1 ON e1.SectionID = sec1.SectionID
WHERE sec1.CourseID = 'CS1001'
  AND e1.Status = 'COMPLETED'
  AND e1.StudentID NOT IN (
      SELECT e2.StudentID
      FROM ENROLLMENT e2
      JOIN SECTION sec2 ON e2.SectionID = sec2.SectionID
      WHERE sec2.CourseID = 'CS2001'
        AND e2.Status = 'COMPLETED'
  );

-- ============================================
-- Relational Algebra Summary
-- ============================================
-- Basic Operations:
-- 1. Selection (σ): Filter rows - WHERE clause
-- 2. Projection (π): Select columns - SELECT columns
-- 3. Join (⨝): Combine relations - JOIN
-- 4. Union (∪): Combine results - UNION
-- 5. Intersection (∩): Common elements - INTERSECT
-- 6. Difference (-): Remove elements - MINUS
-- 7. Cartesian Product (×): All combinations - CROSS JOIN
-- 8. Division (÷): "For all" queries - NOT EXISTS
-- 9. Rename (ρ): Alias - AS keyword
-- 
-- Derived Operations:
-- - Intersection: R ∩ S = R - (R - S)
-- - Join: R ⨝ S = σ(condition)(R × S)
-- - Outer Join: Preserves unmatched tuples
-- ============================================

