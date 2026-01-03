-- ============================================
-- Populate Complete Curriculum Data (All Programs, 8 Semesters)
-- Programs: CS, SE, ENG, MATH, PHY, BBA
-- ============================================

-- 1. Ensure Departments Exist
MERGE INTO DEPARTMENT d USING DUAL ON (d.DepartmentID = 'DEPT0001')
WHEN NOT MATCHED THEN INSERT (DepartmentID, DepartmentName, HeadOfDepartment, BuildingLocation) 
VALUES ('DEPT0001', 'Computer Science', 'Dr. Ahmed Khan', 'Building A');

MERGE INTO DEPARTMENT d USING DUAL ON (d.DepartmentID = 'DEPT0002')
WHEN NOT MATCHED THEN INSERT (DepartmentID, DepartmentName, HeadOfDepartment, BuildingLocation) 
VALUES ('DEPT0002', 'English', 'Dr. Johnson', 'Building B');

MERGE INTO DEPARTMENT d USING DUAL ON (d.DepartmentID = 'DEPT0003')
WHEN NOT MATCHED THEN INSERT (DepartmentID, DepartmentName, HeadOfDepartment, BuildingLocation) 
VALUES ('DEPT0003', 'Physics', 'Dr. Einstein', 'Building C');

MERGE INTO DEPARTMENT d USING DUAL ON (d.DepartmentID = 'DEPT0004')
WHEN NOT MATCHED THEN INSERT (DepartmentID, DepartmentName, HeadOfDepartment, BuildingLocation) 
VALUES ('DEPT0004', 'Mathematics', 'Dr. Turing', 'Building D');

MERGE INTO DEPARTMENT d USING DUAL ON (d.DepartmentID = 'DEPT0005')
WHEN NOT MATCHED THEN INSERT (DepartmentID, DepartmentName, HeadOfDepartment, BuildingLocation) 
VALUES ('DEPT0005', 'Business', 'Dr. Smith', 'Building E');

-- 2. Insert Courses and Program Mappings
BEGIN
    -- ============================================
    -- COMPUTER SCIENCE (CS) - 8 Semesters
    -- ============================================
    
    -- Semester 1
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS1001', 'Introduction to Programming', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 1, 'CS1001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH1001', 'Calculus I', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 1, 'MATH1001');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY1001', 'Physics I', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 1, 'PHY1001');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG1001', 'English Composition', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 1, 'ENG1001');

    -- Semester 2
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS1002', 'Data Structures', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 2, 'CS1002');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH1002', 'Calculus II', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 2, 'MATH1002');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY1002', 'Physics II', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 2, 'PHY1002');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH1003', 'Discrete Mathematics', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 2, 'MATH1003');

    -- Semester 3
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS2001', 'Object Oriented Programming', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 3, 'CS2001');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS2002', 'Digital Logic Design', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 3, 'CS2002');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH2001', 'Linear Algebra', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 3, 'MATH2001');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH2002', 'Probability & Statistics', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 3, 'MATH2002');

    -- Semester 4
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS2003', 'Database Systems', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 4, 'CS2003');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS2004', 'Operating Systems', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 4, 'CS2004');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS2005', 'Computer Networks', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 4, 'CS2005');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS2006', 'Algorithm Analysis', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 4, 'CS2006');

    -- Semester 5
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS3001', 'Web Development', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 5, 'CS3001');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS3002', 'Artificial Intelligence', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 5, 'CS3002');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS3003', 'Microprocessor Systems', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 5, 'CS3003');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS3007', 'Software Engineering', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 5, 'CS3007');

    -- Semester 6
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS3004', 'Software Project Management', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 6, 'CS3004');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS3005', 'Compiler Design', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 6, 'CS3005');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS3006', 'Computer Graphics', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 6, 'CS3006');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS3008', 'Machine Learning', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 6, 'CS3008');

    -- Semester 7
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS4001', 'Mobile & Cloud Computing', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 7, 'CS4001');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS4002', 'Information Security', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 7, 'CS4002');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS4005', 'Distributed Systems', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 7, 'CS4005');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS4006', 'Big Data Analytics', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 7, 'CS4006');

    -- Semester 8
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS4003', 'Capstone Project', 6, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 8, 'CS4003');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS4004', 'Advanced AI & Data Science', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 8, 'CS4004');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('CS4007', 'Blockchain Technology', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('CS', 8, 'CS4007');

    -- ============================================
    -- SOFTWARE ENGINEERING (SE) - 8 Semesters
    -- ============================================
    
    -- Semester 1 (Same as CS)
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 1, 'CS1001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 1, 'MATH1001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 1, 'PHY1001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 1, 'ENG1001');

    -- Semester 2
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 2, 'CS1002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 2, 'MATH1002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 2, 'PHY1002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 2, 'MATH1003');

    -- Semester 3
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 3, 'CS2001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 3, 'CS2002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 3, 'MATH2001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE2001', 'Software Requirements', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 3, 'SE2001');

    -- Semester 4
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 4, 'CS2003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 4, 'CS2004');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE2002', 'Software Design & Architecture', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 4, 'SE2002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE2003', 'Software Testing', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 4, 'SE2003');

    -- Semester 5
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 5, 'CS3001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE3001', 'Agile Development', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 5, 'SE3001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE3002', 'DevOps & CI/CD', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 5, 'SE3002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE3003', 'Quality Assurance', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 5, 'SE3003');

    -- Semester 6
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 6, 'CS3004');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE3004', 'UI/UX Design', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 6, 'SE3004');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE3005', 'Software Metrics', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 6, 'SE3005');
    
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 6, 'CS3008');

    -- Semester 7
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE4001', 'Software Maintenance', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 7, 'SE4001');
    
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 7, 'CS4001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 7, 'CS4002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE4002', 'Enterprise Architecture', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 7, 'SE4002');

    -- Semester 8
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE4003', 'Final Year Project', 6, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 8, 'SE4003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE4004', 'Software Economics', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 8, 'SE4004');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('SE4005', 'Research Methods', 3, 'DEPT0001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('SE', 8, 'SE4005');

    -- ============================================
    -- ENGLISH (ENG) - 8 Semesters
    -- ============================================
    
    -- Semester 1
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG1002', 'Composition I', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 1, 'ENG1002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG1003', 'Introduction to Literature', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 1, 'ENG1003');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG1004', 'English Grammar', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 1, 'ENG1004');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG1005', 'Communication Skills', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 1, 'ENG1005');

    -- Semester 2
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG1006', 'Composition II', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 2, 'ENG1006');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG1007', 'World Literature I', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 2, 'ENG1007');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG1008', 'Linguistics I', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 2, 'ENG1008');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG1009', 'Critical Thinking', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 2, 'ENG1009');

    -- Semester 3
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG2001', 'Shakespeare Studies', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 3, 'ENG2001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG2002', 'American Literature', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 3, 'ENG2002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG2003', 'Poetry Analysis', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 3, 'ENG2003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG2004', 'Creative Writing I', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 3, 'ENG2004');

    -- Semester 4
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG2005', 'British Literature', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 4, 'ENG2005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG2006', 'Linguistics II', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 4, 'ENG2006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG2007', 'Drama & Theatre', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 4, 'ENG2007');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG2008', 'Rhetoric', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 4, 'ENG2008');

    -- Semester 5
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG3001', 'Modernist Literature', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 5, 'ENG3001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG3002', 'Postcolonial Studies', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 5, 'ENG3002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG3003', 'Literary Theory', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 5, 'ENG3003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG3004', 'Creative Writing II', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 5, 'ENG3004');

    -- Semester 6
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG3005', 'Contemporary Fiction', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 6, 'ENG3005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG3006', 'Film & Media Studies', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 6, 'ENG3006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG3007', 'Women Writers', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 6, 'ENG3007');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG3008', 'Journalism', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 6, 'ENG3008');

    -- Semester 7
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG4001', 'Advanced Poetry', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 7, 'ENG4001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG4002', 'Translation Studies', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 7, 'ENG4002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG4003', 'Digital Humanities', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 7, 'ENG4003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG4004', 'Publishing & Editing', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 7, 'ENG4004');

    -- Semester 8
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG4005', 'Thesis Project', 6, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 8, 'ENG4005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG4006', 'Comparative Literature', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 8, 'ENG4006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('ENG4007', 'Professional Writing', 3, 'DEPT0002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('ENG', 8, 'ENG4007');

    -- ============================================
    -- MATHEMATICS (MATH) - 8 Semesters
    -- ============================================
    
    -- Semester 1
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 1, 'MATH1001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH1004', 'Linear Algebra I', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 1, 'MATH1004');

    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 1, 'CS1001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 1, 'ENG1001');

    -- Semester 2
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 2, 'MATH1002');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 2, 'MATH1003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH1005', 'Differential Equations', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 2, 'MATH1005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH1006', 'Number Theory', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 2, 'MATH1006');

    -- Semester 3
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 3, 'MATH2001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 3, 'MATH2002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH2003', 'Abstract Algebra', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 3, 'MATH2003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH2004', 'Real Analysis I', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 3, 'MATH2004');

    -- Semester 4
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH2005', 'Complex Analysis', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 4, 'MATH2005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH2006', 'Topology', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 4, 'MATH2006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH2007', 'Numerical Methods', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 4, 'MATH2007');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH2008', 'Mathematical Logic', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 4, 'MATH2008');

    -- Semester 5
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH3001', 'Advanced Calculus', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 5, 'MATH3001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH3002', 'Functional Analysis', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 5, 'MATH3002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH3003', 'Optimization Theory', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 5, 'MATH3003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH3004', 'Graph Theory', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 5, 'MATH3004');

    -- Semester 6
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH3005', 'Partial Differential Equations', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 6, 'MATH3005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH3006', 'Mathematical Modeling', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 6, 'MATH3006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH3007', 'Cryptography', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 6, 'MATH3007');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH3008', 'Operations Research', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 6, 'MATH3008');

    -- Semester 7
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH4001', 'Advanced Statistics', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 7, 'MATH4001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH4002', 'Stochastic Processes', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 7, 'MATH4002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH4003', 'Number Theory II', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 7, 'MATH4003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH4004', 'Financial Mathematics', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 7, 'MATH4004');

    -- Semester 8
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH4005', 'Research Thesis', 6, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 8, 'MATH4005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH4006', 'Advanced Topics in Math', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 8, 'MATH4006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('MATH4007', 'Computational Mathematics', 3, 'DEPT0004');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('MATH', 8, 'MATH4007');

    -- ============================================
    -- PHYSICS (PHY) - 8 Semesters
    -- ============================================
    
    -- Semester 1
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY1003', 'Mechanics I', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 1, 'PHY1003');
    
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 1, 'MATH1001');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 1, 'ENG1001');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY1004', 'Physics Lab I', 1, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 1, 'PHY1004');

    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY1005', 'Chemistry', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 1, 'PHY1005');

    -- Semester 2
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY1006', 'Electricity & Magnetism', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 2, 'PHY1006');
    
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 2, 'MATH1002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY1007', 'Physics Lab II', 1, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 2, 'PHY1007');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY1008', 'Waves & Optics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 2, 'PHY1008');

    -- Semester 3
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY2001', 'Quantum Mechanics I', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 3, 'PHY2001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY2002', 'Thermodynamics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 3, 'PHY2002');
    
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 3, 'MATH2001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY2003', 'Electronics I', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 3, 'PHY2003');

    -- Semester 4
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY2004', 'Quantum Mechanics II', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 4, 'PHY2004');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY2005', 'Classical Mechanics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 4, 'PHY2005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY2006', 'Electronics II', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 4, 'PHY2006');
    
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 4, 'MATH2007');

    -- Semester 5
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY3001', 'Atomic & Molecular Physics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 5, 'PHY3001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY3002', 'Solid State Physics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 5, 'PHY3002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY3003', 'Nuclear Physics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 5, 'PHY3003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY3004', 'Computational Physics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 5, 'PHY3004');

    -- Semester 6
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY3005', 'Astrophysics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 6, 'PHY3005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY3006', 'Particle Physics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 6, 'PHY3006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY3007', 'Plasma Physics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 6, 'PHY3007');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY3008', 'Optics & Photonics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 6, 'PHY3008');

    -- Semester 7
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY4001', 'Quantum Field Theory', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 7, 'PHY4001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY4002', 'Relativity', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 7, 'PHY4002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY4003', 'Condensed Matter', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 7, 'PHY4003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY4004', 'High Energy Physics', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 7, 'PHY4004');

    -- Semester 8
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY4005', 'Research Thesis', 6, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 8, 'PHY4005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY4006', 'Advanced Laboratory', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 8, 'PHY4006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('PHY4007', 'Cosmology', 3, 'DEPT0003');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('PHY', 8, 'PHY4007');

    -- ============================================
    -- BUSINESS ADMINISTRATION (BBA) - 8 Semesters
    -- ============================================
    
    -- Semester 1
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA1001', 'Principles of Management', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 1, 'BBA1001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA1002', 'Financial Accounting', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 1, 'BBA1002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA1003', 'Microeconomics', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 1, 'BBA1003');
    
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 1, 'ENG1001');

    -- Semester 2
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA1004', 'Managerial Accounting', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 2, 'BBA1004');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA1005', 'Macroeconomics', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 2, 'BBA1005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA1006', 'Business Statistics', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 2, 'BBA1006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA1007', 'Business Law', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 2, 'BBA1007');

    -- Semester 3
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA2001', 'Marketing Management', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 3, 'BBA2001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA2002', 'Human Resource Management', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 3, 'BBA2002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA2003', 'Organizational Behavior', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 3, 'BBA2003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA2004', 'Business Ethics', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 3, 'BBA2004');

    -- Semester 4
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA2005', 'Financial Management', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 4, 'BBA2005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA2006', 'Operations Management', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 4, 'BBA2006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA2007', 'Information Systems', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 4, 'BBA2007');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA2008', 'Supply Chain Management', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 4, 'BBA2008');

    -- Semester 5
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA3001', 'Strategic Management', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 5, 'BBA3001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA3002', 'Investment Analysis', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 5, 'BBA3002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA3003', 'International Business', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 5, 'BBA3003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA3004', 'Entrepreneurship', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 5, 'BBA3004');

    -- Semester 6
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA3005', 'Corporate Finance', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 6, 'BBA3005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA3006', 'Digital Marketing', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 6, 'BBA3006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA3007', 'Consumer Behavior', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 6, 'BBA3007');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA3008', 'Project Management', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 6, 'BBA3008');

    -- Semester 7
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA4001', 'Business Analytics', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 7, 'BBA4001');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA4002', 'Risk Management', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 7, 'BBA4002');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA4003', 'Corporate Governance', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 7, 'BBA4003');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA4004', 'Leadership & Change', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 7, 'BBA4004');

    -- Semester 8
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA4005', 'Business Capstone', 6, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 8, 'BBA4005');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA4006', 'Global Business Strategy', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 8, 'BBA4006');
    
    INSERT INTO COURSE (CourseID, CourseName, CreditHours, DepartmentID) VALUES ('BBA4007', 'Business Innovation', 3, 'DEPT0005');
    INSERT INTO PROGRAM_COURSE (Program, Semester, CourseID) VALUES ('BBA', 8, 'BBA4007');

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        NULL; -- Ignore duplicates if re-run
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
COMMIT;
