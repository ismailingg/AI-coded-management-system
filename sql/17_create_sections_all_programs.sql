-- ============================================
-- Create Sections for All Programs (Fall 2024)
-- ============================================

BEGIN
    -- ============================================
    -- COMPUTER SCIENCE (CS) - Semester 1
    -- ============================================
    -- CS courses taught by CS faculty (FAC0001, FAC0005)
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS1001', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    -- Math courses taught by Math faculty (FAC0004)
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1001', 'FAC0004', 'FALL', 2024, 40, 'A');
    
    -- Physics courses taught by Physics faculty (FAC0003)
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1001', 'FAC0003', 'FALL', 2024, 40, 'A');
    
    -- English courses taught by English faculty (FAC0002)
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1001', 'FAC0002', 'FALL', 2024, 40, 'A');

    -- ============================================
    -- PHYSICS (PHY) - Semester 1
    -- ============================================
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1003', 'FAC0003', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1004', 'FAC0003', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1005', 'FAC0003', 'FALL', 2024, 40, 'A');

    -- ============================================
    -- ENGLISH (ENG) - Semester 1
    -- ============================================
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1002', 'FAC0002', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1003', 'FAC0002', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1004', 'FAC0002', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1005', 'FAC0002', 'FALL', 2024, 40, 'A');

    -- ============================================
    -- MATHEMATICS (MATH) - Semester 1
    -- ============================================
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1004', 'FAC0004', 'FALL', 2024, 40, 'A');

    -- ============================================
    -- SOFTWARE ENGINEERING (SE) - Semester 1 (shares CS courses)
    -- Already created above
    -- ============================================

    -- ============================================
    -- BUSINESS ADMINISTRATION (BBA) - Semester 1
    -- ============================================
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1001', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1002', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1003', 'FAC0001', 'FALL', 2024, 40, 'A');

    -- ============================================
    -- CS Semester 2 Courses
    -- ============================================
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS1002', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1002', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1002', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1003', 'FAC0001', 'FALL', 2024, 40, 'A');

    -- ============================================
    -- CS Semester 3 Courses
    -- ============================================
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS2001', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS2002', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH2001', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH2002', 'FAC0001', 'FALL', 2024, 40, 'A');

    -- ============================================
    -- PHY Semester 2 Courses
    -- ============================================
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1006', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1007', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1008', 'FAC0001', 'FALL', 2024, 40, 'A');

    -- ============================================
    -- ENG Semester 2 Courses
    -- ============================================
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1006', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1007', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1008', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1009', 'FAC0001', 'FALL', 2024, 40, 'A');

    -- ============================================
    -- MATH Semester 2 Courses
    -- ============================================
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1005', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1006', 'FAC0001', 'FALL', 2024, 40, 'A');

    -- ============================================
    -- BBA Semester 2 Courses
    -- ============================================
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1004', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1005', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1006', 'FAC0001', 'FALL', 2024, 40, 'A');
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1007', 'FAC0001', 'FALL', 2024, 40, 'A');

    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('✓ Sections created successfully for Fall 2024!');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Some sections already exist - skipped duplicates');
        COMMIT;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END;
/

