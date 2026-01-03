-- ============================================
-- University Course Registration & Transcript System
-- Stored Procedures for GPA/CGPA Calculation
--
-- Date: 2024
-- ============================================

-- ============================================
-- Function 1: Calculate GPA for a Specific Semester
-- Description: Calculates Grade Point Average for a given student and semester
-- Returns: GPA (NUMBER)
-- ============================================
CREATE OR REPLACE FUNCTION CALCULATE_SEMESTER_GPA(
    p_student_id VARCHAR2,
    p_semester VARCHAR2,
    p_year NUMBER
) RETURN NUMBER
IS
    v_total_points NUMBER(10,2) := 0;
    v_total_credits NUMBER(5,2) := 0;
    v_gpa NUMBER(4,2);
BEGIN
    -- Calculate weighted GPA: Sum(Points * CreditHours) / Sum(CreditHours)
    SELECT NVL(SUM(g.Points * c.CreditHours), 0),
           NVL(SUM(c.CreditHours), 0)
    INTO v_total_points, v_total_credits
    FROM ENROLLMENT e
    JOIN SECTION s ON e.SectionID = s.SectionID
    JOIN COURSE c ON s.CourseID = c.CourseID
    JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
    WHERE e.StudentID = p_student_id
      AND s.Semester = p_semester
      AND s.Year = p_year
      AND e.Status = 'COMPLETED'
      AND g.GradeValue NOT IN ('W', 'I'); -- Exclude withdrawals and incompletes
    
    -- Calculate GPA
    IF v_total_credits > 0 THEN
        v_gpa := ROUND(v_total_points / v_total_credits, 2);
    ELSE
        v_gpa := NULL;
    END IF;
    
    RETURN v_gpa;
EXCEPTION
    WHEN OTHERS THEN
        RETURN NULL;
END;
/

-- ============================================
-- Function 2: Calculate CGPA (Cumulative GPA)
-- Description: Calculates Cumulative Grade Point Average for a student across all semesters
-- Returns: CGPA (NUMBER)
-- ============================================
CREATE OR REPLACE FUNCTION CALCULATE_CGPA(
    p_student_id VARCHAR2
) RETURN NUMBER
IS
    v_total_points NUMBER(10,2) := 0;
    v_total_credits NUMBER(5,2) := 0;
    v_cgpa NUMBER(4,2);
BEGIN
    -- Calculate weighted CGPA: Sum(Points * CreditHours) / Sum(CreditHours)
    SELECT NVL(SUM(g.Points * c.CreditHours), 0),
           NVL(SUM(c.CreditHours), 0)
    INTO v_total_points, v_total_credits
    FROM ENROLLMENT e
    JOIN SECTION s ON e.SectionID = s.SectionID
    JOIN COURSE c ON s.CourseID = c.CourseID
    JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
    WHERE e.StudentID = p_student_id
      AND e.Status = 'COMPLETED'
      AND g.GradeValue NOT IN ('W', 'I'); -- Exclude withdrawals and incompletes
    
    -- Calculate CGPA
    IF v_total_credits > 0 THEN
        v_cgpa := ROUND(v_total_points / v_total_credits, 2);
    ELSE
        v_cgpa := NULL;
    END IF;
    
    RETURN v_cgpa;
EXCEPTION
    WHEN OTHERS THEN
        RETURN NULL;
END;
/

-- ============================================
-- Function 3: Get Total Credit Hours Completed
-- Description: Returns total credit hours completed by a student
-- Returns: Total Credits (NUMBER)
-- ============================================
CREATE OR REPLACE FUNCTION GET_TOTAL_CREDITS(
    p_student_id VARCHAR2
) RETURN NUMBER
IS
    v_total_credits NUMBER(5,2) := 0;
BEGIN
    SELECT NVL(SUM(c.CreditHours), 0)
    INTO v_total_credits
    FROM ENROLLMENT e
    JOIN SECTION s ON e.SectionID = s.SectionID
    JOIN COURSE c ON s.CourseID = c.CourseID
    JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
    WHERE e.StudentID = p_student_id
      AND e.Status = 'COMPLETED'
      AND g.GradeValue NOT IN ('W', 'I');
    
    RETURN v_total_credits;
EXCEPTION
    WHEN OTHERS THEN
        RETURN 0;
END;
/

-- ============================================
-- Procedure 1: Register Student for a Course
-- Description: Registers a student for a course section
-- ============================================
CREATE OR REPLACE PROCEDURE REGISTER_COURSE(
    p_student_id VARCHAR2,
    p_section_id VARCHAR2,
    p_approval_status VARCHAR2 DEFAULT 'PENDING'
)
IS
    v_enrollment_id NUMBER;
BEGIN
    -- Insert enrollment
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES (p_student_id, p_section_id, SYSDATE, 'ENROLLED', p_approval_status)
    RETURNING EnrollmentID INTO v_enrollment_id;
    
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Enrollment successful. Enrollment ID: ' || v_enrollment_id);
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

-- ============================================
-- Procedure 1.1: Register Student Automatically (Round Robin/Available Section)
-- Description: Registers a student for the first available section of a course
-- ============================================
CREATE OR REPLACE PROCEDURE REGISTER_STUDENT_AUTO(
    p_student_id VARCHAR2,
    p_course_id VARCHAR2
)
IS
    v_section_id VARCHAR2(15);
    v_found BOOLEAN := FALSE;
    
    CURSOR c_sections IS
        SELECT SectionID 
        FROM SECTION 
        WHERE CourseID = p_course_id 
          AND Semester = 'FALL' -- Assumption: Current active term
          AND Year = 2024
          AND EnrollmentCount < Capacity
        ORDER BY SectionName; -- A, B, C...
BEGIN
    -- Find first available section
    OPEN c_sections;
    FETCH c_sections INTO v_section_id;
    
    IF c_sections%FOUND THEN
        v_found := TRUE;
    END IF;
    CLOSE c_sections;
    
    IF v_found THEN
        -- Call existing register logic
        -- This will handle the INSERT and Trigger validation
        REGISTER_COURSE(p_student_id, v_section_id);
        DBMS_OUTPUT.PUT_LINE('Automatically enrolled in Section: ' || v_section_id);
    ELSE
        RAISE_APPLICATION_ERROR(-20020, 'No available sections for this course. All sections are full.');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

-- ============================================
-- Procedure 2: Drop Course Enrollment
-- Description: Drops a student from a course enrollment
-- ============================================
CREATE OR REPLACE PROCEDURE DROP_COURSE(
    p_student_id VARCHAR2,
    p_section_id VARCHAR2
)
IS
    v_rows_updated NUMBER;
BEGIN
    UPDATE ENROLLMENT
    SET Status = 'DROPPED',
        ApprovalStatus = 'APPROVED'
    WHERE StudentID = p_student_id
      AND SectionID = p_section_id
      AND Status = 'ENROLLED';
    
    v_rows_updated := SQL%ROWCOUNT;
    
    IF v_rows_updated = 0 THEN
        RAISE_APPLICATION_ERROR(-20010, 'No active enrollment found to drop.');
    END IF;
    
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Course dropped successfully.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

-- ============================================
-- Procedure 3: Assign Grade to Student Enrollment
-- Description: Assigns or updates a grade for a student enrollment
-- ============================================
CREATE OR REPLACE PROCEDURE ASSIGN_GRADE(
    p_enrollment_id NUMBER,
    p_grade_value VARCHAR2,
    p_points NUMBER
)
IS
    v_grade_id NUMBER;
    v_grade_exists NUMBER;
BEGIN
    -- Check if grade already exists
    SELECT COUNT(*)
    INTO v_grade_exists
    FROM GRADE
    WHERE EnrollmentID = p_enrollment_id;
    
    IF v_grade_exists > 0 THEN
        -- Update existing grade
        UPDATE GRADE
        SET GradeValue = p_grade_value,
            Points = p_points,
            AssignmentDate = SYSDATE
        WHERE EnrollmentID = p_enrollment_id;
        
        DBMS_OUTPUT.PUT_LINE('Grade updated successfully.');
    ELSE
        -- Insert new grade
        INSERT INTO GRADE (EnrollmentID, GradeValue, Points, AssignmentDate)
        VALUES (p_enrollment_id, p_grade_value, p_points, SYSDATE)
        RETURNING GradeID INTO v_grade_id;
        
        DBMS_OUTPUT.PUT_LINE('Grade assigned successfully. Grade ID: ' || v_grade_id);
    END IF;
    
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

-- ============================================
-- Procedure 4: Approve Enrollment
-- Description: Approves a pending enrollment
-- ============================================
CREATE OR REPLACE PROCEDURE APPROVE_ENROLLMENT(
    p_enrollment_id NUMBER
)
IS
    v_rows_updated NUMBER;
BEGIN
    UPDATE ENROLLMENT
    SET ApprovalStatus = 'APPROVED'
    WHERE EnrollmentID = p_enrollment_id
      AND ApprovalStatus = 'PENDING';
    
    v_rows_updated := SQL%ROWCOUNT;
    
    IF v_rows_updated = 0 THEN
        RAISE_APPLICATION_ERROR(-20011, 'No pending enrollment found with this ID.');
    END IF;
    
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Enrollment approved successfully.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

-- ============================================
-- Procedure 5: Reject Enrollment
-- Description: Rejects a pending enrollment
-- ============================================
CREATE OR REPLACE PROCEDURE REJECT_ENROLLMENT(
    p_enrollment_id NUMBER
)
IS
    v_rows_updated NUMBER;
BEGIN
    UPDATE ENROLLMENT
    SET ApprovalStatus = 'REJECTED',
        Status = 'DROPPED'
    WHERE EnrollmentID = p_enrollment_id
      AND ApprovalStatus = 'PENDING';
    
    v_rows_updated := SQL%ROWCOUNT;
    
    IF v_rows_updated = 0 THEN
        RAISE_APPLICATION_ERROR(-20012, 'No pending enrollment found with this ID.');
    END IF;
    
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Enrollment rejected successfully.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

-- ============================================
-- Procedure 6: Display Student Transcript
-- Description: Displays student transcript with GPA and CGPA
-- ============================================
CREATE OR REPLACE PROCEDURE DISPLAY_STUDENT_TRANSCRIPT(
    p_student_id VARCHAR2
)
IS
    v_student_name VARCHAR2(100);
    v_cgpa NUMBER(4,2);
    v_total_credits NUMBER(5,2);
    CURSOR c_transcript IS
        SELECT s.Semester,
               s.Year,
               c.CourseID,
               c.CourseName,
               c.CreditHours,
               g.GradeValue,
               g.Points,
               CALCULATE_SEMESTER_GPA(p_student_id, s.Semester, s.Year) AS SemesterGPA
        FROM ENROLLMENT e
        JOIN SECTION s ON e.SectionID = s.SectionID
        JOIN COURSE c ON s.CourseID = c.CourseID
        LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
        WHERE e.StudentID = p_student_id
          AND e.Status IN ('ENROLLED', 'COMPLETED')
        ORDER BY s.Year DESC, s.Semester DESC, c.CourseID;
BEGIN
    -- Get student name
    SELECT FirstName || ' ' || LastName
    INTO v_student_name
    FROM STUDENT
    WHERE StudentID = p_student_id;
    
    -- Calculate CGPA and total credits
    v_cgpa := CALCULATE_CGPA(p_student_id);
    v_total_credits := GET_TOTAL_CREDITS(p_student_id);
    
    -- Display header
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('OFFICIAL TRANSCRIPT');
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('Student Name: ' || v_student_name);
    DBMS_OUTPUT.PUT_LINE('Student ID: ' || p_student_id);
    DBMS_OUTPUT.PUT_LINE('CGPA: ' || NVL(TO_CHAR(v_cgpa), 'N/A'));
    DBMS_OUTPUT.PUT_LINE('Total Credits: ' || TO_CHAR(v_total_credits));
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('');
    
    -- Display transcript
    FOR rec IN c_transcript LOOP
        DBMS_OUTPUT.PUT_LINE(
            RPAD(rec.Semester || ' ' || TO_CHAR(rec.Year), 15) ||
            RPAD(rec.CourseID, 12) ||
            RPAD(rec.CourseName, 30) ||
            RPAD(TO_CHAR(rec.CreditHours), 8) ||
            RPAD(NVL(rec.GradeValue, '-'), 8) ||
            RPAD(NVL(TO_CHAR(rec.Points), '-'), 8) ||
            RPAD(NVL(TO_CHAR(rec.SemesterGPA), '-'), 10)
        );
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('========================================');
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Student not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        RAISE;
END;
/

-- ============================================
-- Procedure 7: Generate Standard Assessments
-- Description: Creates standard assessments (Mid, Assign, Quiz, Final) for a section
-- ============================================
CREATE OR REPLACE PROCEDURE GENERATE_STANDARD_ASSESSMENTS(
    p_section_id VARCHAR2
)
IS
BEGIN
    -- Midterm: 20%
    INSERT INTO ASSESSMENT (SectionID, AssessmentName, TotalMarks, Weightage)
    VALUES (p_section_id, 'Midterm Exam', 100, 0.20);
    
    -- Assignments: 15%
    INSERT INTO ASSESSMENT (SectionID, AssessmentName, TotalMarks, Weightage)
    VALUES (p_section_id, 'Assignments', 100, 0.15);

    -- Quizzes: 15%
    INSERT INTO ASSESSMENT (SectionID, AssessmentName, TotalMarks, Weightage)
    VALUES (p_section_id, 'Quizzes', 100, 0.15);
    
    -- Final Exam: 50%
    INSERT INTO ASSESSMENT (SectionID, AssessmentName, TotalMarks, Weightage)
    VALUES (p_section_id, 'Final Exam', 100, 0.50);
    
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

-- ============================================
-- Procedure 8: Calculate Final Grades
-- Description: Calculates final grades based on assessments and updates GRADE table
-- ============================================
CREATE OR REPLACE PROCEDURE CALCULATE_FINAL_GRADES(
    p_section_id VARCHAR2
)
IS
    CURSOR c_students IS
        SELECT EnrollmentID 
        FROM ENROLLMENT 
        WHERE SectionID = p_section_id AND Status = 'ENROLLED';
        
    v_total_score NUMBER(5,2);
    v_grade_value VARCHAR2(2);
    v_points NUMBER(3,2);
BEGIN
    FOR r_stud IN c_students LOOP
        -- Calculate weighted score
        -- Score = Sum( (MarksObtained / TotalMarks) * Weightage * 100 )
        SELECT NVL(SUM( (ar.MarksObtained / a.TotalMarks) * a.Weightage * 100 ), 0)
        INTO v_total_score
        FROM ASSESSMENT_RESULT ar
        JOIN ASSESSMENT a ON ar.AssessmentID = a.AssessmentID
        WHERE ar.EnrollmentID = r_stud.EnrollmentID;
        
        -- Determine Grade
        IF v_total_score >= 90 THEN
            v_grade_value := 'A+'; v_points := 4.0;
        ELSIF v_total_score >= 85 THEN
            v_grade_value := 'A'; v_points := 4.0;
        ELSIF v_total_score >= 80 THEN
            v_grade_value := 'A-'; v_points := 3.7;
        ELSIF v_total_score >= 75 THEN
            v_grade_value := 'B+'; v_points := 3.3;
        ELSIF v_total_score >= 71 THEN
            v_grade_value := 'B'; v_points := 3.0;
        ELSIF v_total_score >= 68 THEN
            v_grade_value := 'B-'; v_points := 2.7;
        ELSIF v_total_score >= 64 THEN
            v_grade_value := 'C+'; v_points := 2.3;
        ELSIF v_total_score >= 61 THEN
            v_grade_value := 'C'; v_points := 2.0;
        ELSIF v_total_score >= 58 THEN
            v_grade_value := 'C-'; v_points := 1.7;
        ELSIF v_total_score >= 54 THEN
            v_grade_value := 'D+'; v_points := 1.3;
        ELSIF v_total_score >= 50 THEN
            v_grade_value := 'D'; v_points := 1.0;
        ELSE
            v_grade_value := 'F'; v_points := 0.0;
        END IF;
        
        -- Call Assign Grade Procedure
        ASSIGN_GRADE(r_stud.EnrollmentID, v_grade_value, v_points);
        
        -- Mark enrollment as COMPLETED
        UPDATE ENROLLMENT 
        SET Status = 'COMPLETED' 
        WHERE EnrollmentID = r_stud.EnrollmentID;
        
    END LOOP;
    
    COMMIT;
END;
/

-- ============================================
-- Procedure 7: Update CGPA in Student Record (if we add CGPA column)
-- Description: Utility procedure to update CGPA if stored in student table
-- ============================================
-- Note: This procedure assumes a CGPA column exists in STUDENT table
-- Uncomment if needed after adding the column

/*
CREATE OR REPLACE PROCEDURE UPDATE_STUDENT_CGPA(
    p_student_id VARCHAR2
)
IS
    v_cgpa NUMBER(4,2);
BEGIN
    v_cgpa := CALCULATE_CGPA(p_student_id);
    
    UPDATE STUDENT
    SET CGPA = v_cgpa
    WHERE StudentID = p_student_id;
    
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('CGPA updated to: ' || NVL(TO_CHAR(v_cgpa), 'N/A'));
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/
*/

-- ============================================
-- Stored Procedures Creation Complete
-- ============================================
-- Summary of Functions and Procedures:
-- Functions:
-- 1. CALCULATE_SEMESTER_GPA: Calculates GPA for a specific semester
-- 2. CALCULATE_CGPA: Calculates cumulative GPA
-- 3. GET_TOTAL_CREDITS: Returns total completed credit hours
-- Procedures:
-- 1. REGISTER_COURSE: Registers a student for a course
-- 1.1 REGISTER_STUDENT_AUTO: Registers student in next available section
-- 2. DROP_COURSE: Drops a course enrollment
-- 3. ASSIGN_GRADE: Assigns or updates a grade
-- 4. APPROVE_ENROLLMENT: Approves pending enrollment
-- 5. REJECT_ENROLLMENT: Rejects pending enrollment
-- 6. DISPLAY_STUDENT_TRANSCRIPT: Displays formatted transcript
-- ============================================
