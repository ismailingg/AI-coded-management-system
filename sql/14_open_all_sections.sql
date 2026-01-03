-- ============================================
-- Open Sections for ALL Curriculum Courses
-- Opens sections for courses in ALL Semesters (1-8) for Fall 2024
-- This ensures every course in the catalog is available for registration.
-- ============================================

DECLARE
    v_faculty_id VARCHAR2(10);
    v_year NUMBER := 2024;
    v_semester VARCHAR2(10) := 'FALL';
BEGIN
    -- Loop through all courses defined in PROGRAM_COURSE
    FOR r_course IN (
        SELECT DISTINCT pc.CourseID, pc.Program, pc.Semester, c.DepartmentID, c.CourseName
        FROM PROGRAM_COURSE pc
        JOIN COURSE c ON pc.CourseID = c.CourseID
        ORDER BY pc.Program, pc.Semester
    ) LOOP
        -- 1. Pick a faculty member based on Department
        BEGIN
            SELECT FacultyID INTO v_faculty_id
            FROM FACULTY
            WHERE DepartmentID = r_course.DepartmentID
            AND ROWNUM = 1;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                -- Fallback to any faculty if dept has none
                BEGIN
                    SELECT FacultyID INTO v_faculty_id FROM FACULTY WHERE ROWNUM = 1;
                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        CONTINUE; -- Skip if no faculty at all (shouldn't happen)
                END;
        END;

        -- 2. Check if section already exists for this course/term
        -- If not, insert it. We use MERGE to avoid duplicates.
        MERGE INTO SECTION s
        USING DUAL
        ON (s.CourseID = r_course.CourseID AND s.Year = v_year AND s.Semester = v_semester)
        WHEN NOT MATCHED THEN
            INSERT (CourseID, FacultyID, Semester, Year, Capacity, EnrollmentCount, SectionName)
            VALUES (r_course.CourseID, v_faculty_id, v_semester, v_year, 40, 0, 'A');
            
        -- DBMS_OUTPUT.PUT_LINE('Ensured Section for: ' || r_course.CourseName || ' (' || r_course.Program || '-S' || r_course.Semester || ')');
    END LOOP;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('All sections for Fall 2024 have been opened successfully.');
END;
/


