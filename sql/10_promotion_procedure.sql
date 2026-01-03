-- ============================================
-- Stored Procedure for Student Promotion11
-- ============================================

CREATE OR REPLACE PROCEDURE PROMOTE_STUDENTS(
    p_min_gpa NUMBER DEFAULT 2.0
)
IS
    CURSOR c_students IS
        SELECT StudentID, CurrentSemester, Program
        FROM STUDENT
        WHERE CurrentSemester < 8; -- Assuming 8 is max semester
        
    v_sem_gpa NUMBER;
    v_promoted_count NUMBER := 0;
BEGIN
    FOR r_student IN c_students LOOP
        -- Calculate GPA for their CURRENT semester
        -- Note: We need to know the YEAR and SEMESTER (Fall/Spring) dynamically.
        -- For simplicity in this demo, we assume we are checking the 'latest' completed semester.
        -- In a real system, you'd pass the Academic Term to check (e.g., 'FALL', 2024).
        
        -- Reset variables
        v_sem_gpa := NULL;

        -- Use block to handle NO_DATA_FOUND
        BEGIN
            SELECT CALCULATE_SEMESTER_GPA(r_student.StudentID, Semester, Year)
            INTO v_sem_gpa
            FROM (
                SELECT s.Semester, s.Year
                FROM ENROLLMENT e
                JOIN SECTION s ON e.SectionID = s.SectionID
                WHERE e.StudentID = r_student.StudentID
                ORDER BY s.Year DESC, 
                         CASE s.Semester 
                             WHEN 'FALL' THEN 3 
                             WHEN 'SUMMER' THEN 2 
                             WHEN 'SPRING' THEN 1 
                             ELSE 0 
                         END DESC
            )
            WHERE ROWNUM = 1;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                v_sem_gpa := NULL;
        END;
        
        -- If GPA is good, promote
        IF v_sem_gpa IS NOT NULL AND v_sem_gpa >= p_min_gpa THEN
            UPDATE STUDENT
            SET CurrentSemester = CurrentSemester + 1
            WHERE StudentID = r_student.StudentID;
            
            v_promoted_count := v_promoted_count + 1;
        END IF;
    END LOOP;
    
    COMMIT;
    -- DBMS_OUTPUT is not easily captured by Node, but the count logic is here.
END;
/
