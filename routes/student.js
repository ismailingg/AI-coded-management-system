const express = require('express');
const router = express.Router();
const db = require('../config/db');

// Program name to code mapping (handles both full names and codes) - LOWERCASE keys for case-insensitive matching
const PROGRAM_MAP = {
    // Full names -> codes (lowercase)
    'computer science': 'CS',
    'software engineering': 'SE',
    'english': 'ENG',
    'mathematics': 'MATH',
    'physics': 'PHY',
    'business administration': 'BBA',
    // Codes -> codes (lowercase)
    'cs': 'CS',
    'se': 'SE',
    'eng': 'ENG',
    'math': 'MATH',
    'phy': 'PHY',
    'bba': 'BBA'
};

// Program code to full name mapping (for display)
const PROGRAM_NAMES = {
    'CS': 'Computer Science',
    'SE': 'Software Engineering',
    'ENG': 'English',
    'MATH': 'Mathematics',
    'PHY': 'Physics',
    'BBA': 'Business Administration'
};

// Helper function to normalize program value to code (case-insensitive)
function getProgramCode(program) {
    if (!program) return 'CS'; // Default
    const normalized = program.toString().toLowerCase().trim();
    const code = PROGRAM_MAP[normalized];
    console.log(`[DEBUG] getProgramCode: input="${program}", normalized="${normalized}", result="${code || program}"`);
    return code || program; // Return mapped value or original if not found
}

// Helper function to get program full name
function getProgramName(code) {
    return PROGRAM_NAMES[code] || code;
}

// Register for a course (Calls REGISTER_STUDENT_AUTO procedure)
router.post('/register', async (req, res) => {
    const { studentId, courseId } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        // Note: We are using a stored procedure that handles the INSERT
        await connection.execute(
            `BEGIN REGISTER_STUDENT_AUTO(:id, :cid); END;`,
            {
                id: studentId,
                cid: courseId
            }
        );
        // Commit is handled in the procedure or here if autoCommit is off
        // But our db.js sets autoCommit = true for simplicity, though the procedure has explicit COMMIT.
        
        res.json({ success: true, message: 'Registration successful' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Drop a course (Calls DROP_COURSE procedure)
router.post('/drop', async (req, res) => {
    const { studentId, sectionId } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        await connection.execute(
            `BEGIN DROP_COURSE(:id, :sec); END;`,
            {
                id: studentId,
                sec: sectionId
            }
        );
        res.json({ success: true, message: 'Course dropped successfully' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get available courses (Filtered by Student's Program and Semester)
router.get('/courses/:studentId', async (req, res) => {
    const studentId = req.params.studentId;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        // 1. Get Student's Program and Current Semester
        // Note: Using NVL to default if null, assuming we updated schema
        const studentInfo = await connection.execute(
            `SELECT NVL(Program, 'CS') as Program, NVL(CurrentSemester, 1) as CurrentSemester 
             FROM STUDENT WHERE StudentID = :id`,
            [studentId],
            { outFormat: 4002 }
        );

        // IF the above fails because columns don't exist, fallback to hardcoded defaults
        // This handles the case where STUDENT table hasn't been altered to include Program/CurrentSemester
        let PROGRAM = 'CS';
        let CURRENTSEMESTER = 1;

        if (studentInfo.rows.length > 0) {
             // Try to read from rows if columns existed
             // Use getProgramCode to normalize full names like 'Mathematics' to codes like 'MATH'
             const rawProgram = studentInfo.rows[0].PROGRAM;
             if (rawProgram) PROGRAM = getProgramCode(rawProgram);
             if (studentInfo.rows[0].CURRENTSEMESTER) CURRENTSEMESTER = studentInfo.rows[0].CURRENTSEMESTER;
             console.log(`[DEBUG] Student ${studentId}: rawProgram="${rawProgram}", mappedProgram="${PROGRAM}", semester=${CURRENTSEMESTER}`);
        } else {
             return res.status(404).json({ success: false, message: 'Student not found' });
        }

        // 2. Get Courses matching Program and Semester
        // Also checks if sections are available for current academic term (e.g., FALL 2024)
        const result = await connection.execute(
            `SELECT 
                c.CourseID, c.CourseName, c.CreditHours, 
                NVL(sec.SectionID, 'N/A') as SectionID, 
                NVL(sec.Semester, 'N/A') as Semester, 
                NVL(sec.Year, 0) as Year,
                NVL(sec.Capacity - sec.EnrollmentCount, 0) as AvailableSlots,
                NVL(f.FirstName || ' ' || f.LastName, 'TBA') as FacultyName,
                CASE 
                    WHEN sec.SectionID IS NOT NULL AND sec.Capacity > sec.EnrollmentCount THEN 'OPEN'
                    WHEN sec.SectionID IS NOT NULL THEN 'FULL'
                    ELSE 'UNAVAILABLE' 
                END as Status
             FROM COURSE c
             JOIN PROGRAM_COURSE pc ON c.CourseID = pc.CourseID
             LEFT JOIN SECTION sec ON c.CourseID = sec.CourseID 
                  AND sec.Year = 2024 
                  AND sec.Semester = 'FALL'
             LEFT JOIN FACULTY f ON sec.FacultyID = f.FacultyID
             WHERE pc.Program = :prog 
               AND pc.Semester = :sem
               -- Exclude already enrolled courses
               AND c.CourseID NOT IN (
                   SELECT c2.CourseID FROM ENROLLMENT e 
                   JOIN SECTION s2 ON e.SectionID = s2.SectionID 
                   JOIN COURSE c2 ON s2.CourseID = c2.CourseID
                   WHERE e.StudentID = :id AND e.Status = 'ENROLLED'
               )`,
            { 
                prog: PROGRAM, 
                sem: CURRENTSEMESTER, 
                id: studentId 
            },
            { outFormat: 4002 }
        );
        console.log(`[DEBUG] Query returned ${result.rows.length} courses for Program="${PROGRAM}", Semester=${CURRENTSEMESTER}`);
        if (result.rows.length === 0) {
            // Debug: check if PROGRAM_COURSE has any entries for this program
            const checkProgramCourse = await connection.execute(
                `SELECT COUNT(*) as CNT FROM PROGRAM_COURSE WHERE Program = :prog AND Semester = :sem`,
                { prog: PROGRAM, sem: CURRENTSEMESTER },
                { outFormat: 4002 }
            );
            console.log(`[DEBUG] PROGRAM_COURSE entries for Program="${PROGRAM}", Semester=${CURRENTSEMESTER}: ${checkProgramCourse.rows[0].CNT}`);
        }
        res.json({
            program: PROGRAM,
            programName: getProgramName(PROGRAM),
            semester: CURRENTSEMESTER,
            courses: result.rows
        });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get Student Transcript (Calls DISPLAY_STUDENT_TRANSCRIPT procedure - technically this proc prints to DBMS_OUTPUT)
// Since DBMS_OUTPUT is hard to capture easily in node-oracledb without extra setup, 
// we will implement the SELECT query from the procedure directly here for the API response.
router.get('/transcript/:id', async (req, res) => {
    const studentId = req.params.id;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        // Fetch Transcript Data
        const result = await connection.execute(
            `SELECT s.Semester, s.Year, c.CourseID, c.CourseName, 
                    c.CreditHours, g.GradeValue, g.Points,
                    CALCULATE_SEMESTER_GPA(:id, s.Semester, s.Year) AS SemesterGPA
             FROM ENROLLMENT e
             JOIN SECTION s ON e.SectionID = s.SectionID
             JOIN COURSE c ON s.CourseID = c.CourseID
             LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
             WHERE e.StudentID = :id
               AND e.Status IN ('ENROLLED', 'COMPLETED')
             ORDER BY s.Year DESC, s.Semester DESC, c.CourseID`,
            [studentId],
            { outFormat: 4002 }
        );

        // Fetch CGPA
        const cgpaResult = await connection.execute(
            `SELECT CALCULATE_CGPA(:id) as CGPA FROM DUAL`,
            [studentId],
            { outFormat: 4002 }
        );
        
        res.json({
            transcript: result.rows,
            cgpa: cgpaResult.rows[0].CGPA
        });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get Student Profile with Stats
router.get('/profile/:studentId', async (req, res) => {
    const studentId = req.params.studentId;
    console.log('Loading profile for student:', studentId);
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        // First check if student exists at all
        const checkStudent = await connection.execute(
            `SELECT StudentID FROM STUDENT WHERE StudentID = :id`,
            [studentId],
            { outFormat: 4002 }
        );
        
        console.log('Student exists check:', checkStudent.rows.length > 0 ? 'YES' : 'NO');
        
        if (checkStudent.rows.length === 0) {
            return res.status(404).json({ success: false, message: 'Student not found in STUDENT table' });
        }
        
        // Get student profile (Program-based, no department)
        const profile = await connection.execute(
            `SELECT st.StudentID, st.FirstName, st.LastName, st.Email, 
                    st.PhoneNumber, TO_CHAR(st.DateOfBirth, 'YYYY-MM-DD') as DateOfBirth,
                    TO_CHAR(st.AdmissionDate, 'YYYY-MM-DD') as AdmissionDate,
                    NVL(st.Program, 'CS') as Program, 
                    NVL(st.CurrentSemester, 1) as CurrentSemester,
                    NVL(CALCULATE_CGPA(st.StudentID), 0) as CGPA,
                    NVL(GET_TOTAL_CREDITS(st.StudentID), 0) as TotalCredits
             FROM STUDENT st
             WHERE st.StudentID = :id`,
            [studentId],
            { outFormat: 4002 }
        );
        
        console.log('Profile query returned:', profile.rows.length, 'rows');
        
        if (profile.rows.length === 0) {
            return res.status(404).json({ success: false, message: 'Student found but profile query failed - check DEPARTMENT join' });
        }
        
        // Normalize program code and add full name for display
        const studentProfile = profile.rows[0];
        const programCode = getProgramCode(studentProfile.PROGRAM);
        studentProfile.PROGRAM = programCode;
        studentProfile.PROGRAMNAME = getProgramName(programCode);
        
        res.json(studentProfile);
    } catch (err) {
        console.error('Error loading student profile:', err);
        console.error('Full error:', err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get Student Current Enrollments
router.get('/enrollments/:studentId', async (req, res) => {
    const studentId = req.params.studentId;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        const enrollments = await connection.execute(
            `SELECT e.EnrollmentID, e.Status, e.ApprovalStatus,
                    c.CourseID, c.CourseName, c.CreditHours,
                    sec.SectionID, sec.Semester, sec.Year,
                    g.GradeValue
             FROM ENROLLMENT e
             JOIN SECTION sec ON e.SectionID = sec.SectionID
             JOIN COURSE c ON sec.CourseID = c.CourseID
             LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
             WHERE e.StudentID = :id
               AND e.Status IN ('ENROLLED', 'PENDING')
             ORDER BY sec.Year DESC, sec.Semester, c.CourseName`,
            [studentId],
            { outFormat: 4002 }
        );
        
        res.json(enrollments.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

module.exports = router;
