-- ============================================
-- Open Sections for Curriculum - Expanded for Semester 2
-- Opens sections for all Semester 2 courses in Fall 2024 (Assuming Fall is the current term)
-- ============================================

DECLARE
    v_faculty_id VARCHAR2(10);
    v_year NUMBER := 2024;
    v_semester VARCHAR2(10) := 'FALL';
BEGIN
    -- Loop through all courses defined for Semester 2 in PROGRAM_COURSE
    FOR r_course IN (
        SELECT DISTINCT pc.CourseID, pc.Program, c.DepartmentID, c.CourseName
        FROM PROGRAM_COURSE pc
        JOIN COURSE c ON pc.CourseID = c.CourseID
        WHERE pc.Semester = 2
    ) LOOP
        -- Pick a faculty member based on Department
        BEGIN
            SELECT FacultyID INTO v_faculty_id
            FROM FACULTY
            WHERE DepartmentID = r_course.DepartmentID
            AND ROWNUM = 1;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                SELECT FacultyID INTO v_faculty_id FROM FACULTY WHERE ROWNUM = 1;
        END;

        -- Check if section already exists for this course/term
        MERGE INTO SECTION s
        USING DUAL
        ON (s.CourseID = r_course.CourseID AND s.Year = v_year AND s.Semester = v_semester)
        WHEN NOT MATCHED THEN
            INSERT (CourseID, FacultyID, Semester, Year, Capacity, EnrollmentCount, SectionName)
            VALUES (r_course.CourseID, v_faculty_id, v_semester, v_year, 40, 0, 'A');
            
        DBMS_OUTPUT.PUT_LINE('Opened Section for: ' || r_course.CourseName);
    END LOOP;
    
    COMMIT;
END;
/

