-- ============================================
-- Add All Missing Sections for Fall 2024
-- Covers Semester 1-8 for all programs
-- ============================================

SET DEFINE OFF;

BEGIN
    -- ============================================
    -- SEMESTER 1 COURSES (All Programs)
    -- ============================================
    
    -- CS/SE Semester 1
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS1001', 'FAC0001', 'FALL', 2024, 40, 'B', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1001', 'FAC0004', 'FALL', 2024, 40, 'B', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1001', 'FAC0003', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1001', 'FAC0002', 'FALL', 2024, 40, 'A', 0);

    -- MATH Semester 1
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1004', 'FAC0004', 'FALL', 2024, 40, 'A', 0);

    -- PHY Semester 1
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1003', 'FAC0003', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1004', 'FAC0003', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1005', 'FAC0003', 'FALL', 2024, 40, 'A', 0);

    -- ENG Semester 1
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1002', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1003', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1004', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1005', 'FAC0002', 'FALL', 2024, 40, 'A', 0);

    -- BBA Semester 1
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1001', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1002', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1003', 'FAC0001', 'FALL', 2024, 40, 'A', 0);

    -- ============================================
    -- SEMESTER 2 COURSES
    -- ============================================
    
    -- CS/SE Semester 2
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS1002', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1002', 'FAC0004', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1002', 'FAC0003', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1003', 'FAC0004', 'FALL', 2024, 40, 'A', 0);

    -- MATH Semester 2
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1005', 'FAC0004', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH1006', 'FAC0004', 'FALL', 2024, 40, 'A', 0);

    -- PHY Semester 2
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1006', 'FAC0003', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1007', 'FAC0003', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY1008', 'FAC0003', 'FALL', 2024, 40, 'A', 0);

    -- ENG Semester 2
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1006', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1007', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1008', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG1009', 'FAC0002', 'FALL', 2024, 40, 'A', 0);

    -- BBA Semester 2
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1004', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1005', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1006', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA1007', 'FAC0001', 'FALL', 2024, 40, 'A', 0);

    -- ============================================
    -- SEMESTER 3 COURSES
    -- ============================================
    
    -- CS/SE Semester 3
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS2001', 'FAC0001', 'FALL', 2024, 40, 'B', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS2002', 'FAC0001', 'FALL', 2024, 40, 'B', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH2001', 'FAC0004', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH2002', 'FAC0004', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'SE2001', 'FAC0001', 'FALL', 2024, 40, 'A', 0);

    -- MATH Semester 3
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH2003', 'FAC0004', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH2004', 'FAC0004', 'FALL', 2024, 40, 'A', 0);

    -- ENG Semester 3
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG2001', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG2002', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG2003', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG2004', 'FAC0002', 'FALL', 2024, 40, 'A', 0);

    -- PHY Semester 3
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY2001', 'FAC0003', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY2002', 'FAC0003', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY2003', 'FAC0003', 'FALL', 2024, 40, 'A', 0);

    -- BBA Semester 3
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA2001', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA2002', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA2003', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA2004', 'FAC0001', 'FALL', 2024, 40, 'A', 0);

    -- ============================================
    -- SEMESTER 4 COURSES
    -- ============================================
    
    -- CS Semester 4
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS2003', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS2004', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS2005', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS2006', 'FAC0001', 'FALL', 2024, 40, 'A', 0);

    -- SE Semester 4
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'SE2002', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'SE2003', 'FAC0001', 'FALL', 2024, 40, 'A', 0);

    -- MATH Semester 4
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH2005', 'FAC0004', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH2006', 'FAC0004', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH2007', 'FAC0004', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'MATH2008', 'FAC0004', 'FALL', 2024, 40, 'A', 0);

    -- ENG Semester 4
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG2005', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG2006', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG2007', 'FAC0002', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'ENG2008', 'FAC0002', 'FALL', 2024, 40, 'A', 0);

    -- PHY Semester 4
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY2004', 'FAC0003', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY2005', 'FAC0003', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'PHY2006', 'FAC0003', 'FALL', 2024, 40, 'A', 0);

    -- BBA Semester 4
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA2005', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA2006', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA2007', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'BBA2008', 'FAC0001', 'FALL', 2024, 40, 'A', 0);

    -- ============================================
    -- SEMESTER 5-8 COURSES (Higher semesters)
    -- ============================================
    
    -- CS Semester 5
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS3001', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS3002', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS3003', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS3007', 'FAC0001', 'FALL', 2024, 40, 'A', 0);

    -- CS Semester 6
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS3004', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS3005', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS3006', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS3008', 'FAC0001', 'FALL', 2024, 40, 'A', 0);

    -- CS Semester 7
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS4001', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS4002', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS4005', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS4006', 'FAC0001', 'FALL', 2024, 40, 'A', 0);

    -- CS Semester 8
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS4003', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS4004', 'FAC0001', 'FALL', 2024, 40, 'A', 0);
    
    INSERT INTO SECTION (SectionID, CourseID, FacultyID, Semester, Year, Capacity, SectionName, EnrollmentCount) 
    VALUES ('SEC' || LPAD(seq_section_id.NEXTVAL, 4, '0'), 'CS4007', 'FAC0001', 'FALL', 2024, 40, 'A', 0);

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('All sections created successfully!');
    
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Some sections already exist - skipped duplicates');
        COMMIT;
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
        ROLLBACK;
END;
/

