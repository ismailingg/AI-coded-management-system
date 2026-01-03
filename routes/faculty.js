const express = require('express');
const router = express.Router();
const db = require('../config/db');

// Get Sections for Faculty
router.get('/sections/:facultyId', async (req, res) => {
    const facultyId = req.params.facultyId;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT sec.SectionID, sec.SectionName, sec.Semester, sec.Year, 
                    c.CourseName, c.CourseID,
                    (SELECT COUNT(*) FROM ENROLLMENT e WHERE e.SectionID = sec.SectionID) as EnrollmentCount
             FROM SECTION sec
             JOIN COURSE c ON sec.CourseID = c.CourseID
             WHERE sec.FacultyID = :fid
             ORDER BY sec.Year DESC, sec.Semester, c.CourseName, sec.SectionName, sec.SectionID`,
            [facultyId],
            { outFormat: 4002 }
        );
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get Students in a Section (Full Details)
router.get('/students/:sectionId', async (req, res) => {
    const sectionId = req.params.sectionId;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT e.EnrollmentID, st.StudentID, st.FirstName, st.LastName, 
                    st.Email, st.PhoneNumber, e.Status, g.GradeValue as FinalGrade
             FROM ENROLLMENT e
             JOIN STUDENT st ON e.StudentID = st.StudentID
             LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
             WHERE e.SectionID = :sid
             ORDER BY st.LastName, st.FirstName`,
            [sectionId],
            { outFormat: 4002 }
        );
        res.json(result.rows);
    } catch (err) {
        console.error('Error loading students:', err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Legacy endpoint for compatibility
router.get('/section/:sectionId/students', async (req, res) => {
    const sectionId = req.params.sectionId;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT e.EnrollmentID, st.StudentID, st.FirstName, st.LastName, 
                    e.Status, g.GradeValue as FinalGrade
             FROM ENROLLMENT e
             JOIN STUDENT st ON e.StudentID = st.StudentID
             LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
             WHERE e.SectionID = :sid AND e.Status = 'ENROLLED'
             ORDER BY st.LastName, st.FirstName`,
            [sectionId],
            { outFormat: 4002 }
        );
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Create Assessment
router.post('/assessment', async (req, res) => {
    const { sectionId, name, totalMarks, weightage } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        await connection.execute(
            `INSERT INTO ASSESSMENT (SectionID, AssessmentName, TotalMarks, Weightage) 
             VALUES (:sid, :name, :marks, :wt)`,
            { sid: sectionId, name: name, marks: totalMarks, wt: weightage }
        );
        res.json({ success: true, message: 'Assessment created' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get Assessments for a Section
router.get('/section/:sectionId/assessments', async (req, res) => {
    const sectionId = req.params.sectionId;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT AssessmentID, AssessmentName, TotalMarks, Weightage 
             FROM ASSESSMENT WHERE SectionID = :sid ORDER BY AssessmentID`,
            [sectionId],
            { outFormat: 4002 }
        );
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Enter Marks for Assessment
router.post('/marks', async (req, res) => {
    const { assessmentId, enrollmentId, marks } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        // Check if exists, update or insert (Merge is cleaner but simpler logic here)
        const check = await connection.execute(
            `SELECT ResultID FROM ASSESSMENT_RESULT WHERE AssessmentID = :aid AND EnrollmentID = :eid`,
            { aid: assessmentId, eid: enrollmentId }
        );

        if (check.rows.length > 0) {
            await connection.execute(
                `UPDATE ASSESSMENT_RESULT SET MarksObtained = :marks 
                 WHERE AssessmentID = :aid AND EnrollmentID = :eid`,
                { marks: marks, aid: assessmentId, eid: enrollmentId }
            );
        } else {
            await connection.execute(
                `INSERT INTO ASSESSMENT_RESULT (AssessmentID, EnrollmentID, MarksObtained) 
                 VALUES (:aid, :eid, :marks)`,
                { aid: assessmentId, eid: enrollmentId, marks: marks }
            );
        }
        res.json({ success: true, message: 'Marks saved' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get Marks for a Section (Pivot-like view would be ideal, but let's send raw list)
router.get('/section/:sectionId/marks', async (req, res) => {
    const sectionId = req.params.sectionId;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT ar.AssessmentID, ar.EnrollmentID, ar.MarksObtained
             FROM ASSESSMENT_RESULT ar
             JOIN ASSESSMENT a ON ar.AssessmentID = a.AssessmentID
             WHERE a.SectionID = :sid`,
            [sectionId],
            { outFormat: 4002 }
        );
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Mark Attendance
router.post('/attendance', async (req, res) => {
    const { sectionId, enrollmentId, date, status } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        // Simple insert
        await connection.execute(
            `INSERT INTO ATTENDANCE (SectionID, EnrollmentID, AttendanceDate, Status) 
             VALUES (:sid, :eid, TO_DATE(:dt, 'YYYY-MM-DD'), :stat)`,
            { sid: sectionId, eid: enrollmentId, dt: date, stat: status }
        );
        res.json({ success: true, message: 'Attendance marked' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get Attendance for a Section
router.get('/section/:sectionId/attendance', async (req, res) => {
    const sectionId = req.params.sectionId;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT EnrollmentID, TO_CHAR(AttendanceDate, 'YYYY-MM-DD') as AttDate, Status 
             FROM ATTENDANCE WHERE SectionID = :sid ORDER BY AttendanceDate DESC`,
            [sectionId],
            { outFormat: 4002 }
        );
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Assign Final Grade (Legacy - kept for compatibility/Finalization)
router.post('/grade', async (req, res) => {
    const { enrollmentId, gradeValue, points } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        await connection.execute(
            `BEGIN ASSIGN_GRADE(:eid, :grade, :pts); END;`,
            {
                eid: enrollmentId,
                grade: gradeValue,
                pts: points
            }
        );
        res.json({ success: true, message: 'Grade assigned successfully' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Initialize Standard Assessments (Standard Scheme)
router.post('/assessment/init', async (req, res) => {
    const { sectionId } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        await connection.execute(
            `BEGIN GENERATE_STANDARD_ASSESSMENTS(:sid); END;`,
            { sid: sectionId }
        );
        res.json({ success: true, message: 'Standard assessments created' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Calculate Final Grades
router.post('/grades/calculate', async (req, res) => {
    const { sectionId } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        await connection.execute(
            `BEGIN CALCULATE_FINAL_GRADES(:sid); END;`,
            { sid: sectionId }
        );
        res.json({ success: true, message: 'Final grades calculated and published' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get Attendance Statistics for a Section
router.get('/attendance-stats/:sectionId', async (req, res) => {
    const sectionId = req.params.sectionId;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        // Get overall stats
        const overallStats = await connection.execute(
            `SELECT 
                COUNT(CASE WHEN Status = 'PRESENT' THEN 1 END) as TotalPresent,
                COUNT(CASE WHEN Status = 'ABSENT' THEN 1 END) as TotalAbsent,
                COUNT(*) as TotalRecords,
                ROUND(COUNT(CASE WHEN Status = 'PRESENT' THEN 1 END) * 100.0 / NULLIF(COUNT(*), 0), 1) as AvgAttendance
             FROM ATTENDANCE
             WHERE SectionID = :sid`,
            [sectionId],
            { outFormat: 4002 }
        );
        
        // Get per-student stats
        const studentStats = await connection.execute(
            `SELECT 
                st.StudentID,
                st.FirstName || ' ' || st.LastName as StudentName,
                COUNT(CASE WHEN a.Status = 'PRESENT' THEN 1 END) as Present,
                COUNT(CASE WHEN a.Status = 'ABSENT' THEN 1 END) as Absent,
                COUNT(*) as TotalClasses,
                ROUND(COUNT(CASE WHEN a.Status = 'PRESENT' THEN 1 END) * 100.0 / NULLIF(COUNT(*), 0), 1) as AttendancePercent
             FROM ENROLLMENT e
             JOIN STUDENT st ON e.StudentID = st.StudentID
             LEFT JOIN ATTENDANCE a ON e.EnrollmentID = a.EnrollmentID
             WHERE e.SectionID = :sid AND e.ApprovalStatus = 'APPROVED'
             GROUP BY st.StudentID, st.FirstName, st.LastName
             ORDER BY st.LastName, st.FirstName`,
            [sectionId],
            { outFormat: 4002 }
        );
        
        res.json({
            avgAttendance: overallStats.rows[0]?.AVGATTENDANCE || 0,
            totalAbsences: overallStats.rows[0]?.TOTALABSENT || 0,
            totalPresent: overallStats.rows[0]?.TOTALPRESENT || 0,
            studentStats: studentStats.rows.map(row => ({
                STUDENTID: row.STUDENTID,
                STUDENTNAME: row.STUDENTNAME,
                PRESENT: row.PRESENT,
                ABSENT: row.ABSENT,
                TOTAL_CLASSES: row.TOTALCLASSES,
                ATTENDANCE_PERCENT: row.ATTENDANCEPERCENT || 0
            }))
        });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

module.exports = router;
