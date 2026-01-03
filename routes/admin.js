const express = require('express');
const router = express.Router();
const db = require('../config/db');

// Approve Enrollment (Calls APPROVE_ENROLLMENT procedure)
router.post('/approve', async (req, res) => {
    const { enrollmentId } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        await connection.execute(
            `BEGIN APPROVE_ENROLLMENT(:eid); END;`,
            { eid: enrollmentId }
        );
        res.json({ success: true, message: 'Enrollment approved successfully' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Reject Enrollment (Calls REJECT_ENROLLMENT procedure)
router.post('/reject', async (req, res) => {
    const { enrollmentId } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        await connection.execute(
            `BEGIN REJECT_ENROLLMENT(:eid); END;`,
            { eid: enrollmentId }
        );
        res.json({ success: true, message: 'Enrollment rejected' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Promote Students
router.post('/promote', async (req, res) => {
    const { minGpa } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        await connection.execute(
            `BEGIN PROMOTE_STUDENTS(:gpa); END;`,
            { gpa: minGpa || 2.0 }
        );
        res.json({ success: true, message: 'Promotion procedure executed successfully' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get Pending Enrollments
router.get('/pending', async (req, res) => {
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT e.EnrollmentID, st.StudentID, st.FirstName || ' ' || st.LastName as StudentName,
                    c.CourseName, sec.SectionID
             FROM ENROLLMENT e
             JOIN SECTION sec ON e.SectionID = sec.SectionID
             JOIN COURSE c ON sec.CourseID = c.CourseID
             JOIN STUDENT st ON e.StudentID = st.StudentID
             WHERE e.ApprovalStatus = 'PENDING'`,
            [],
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

// Get All Courses (for dropdown)
router.get('/courses', async (req, res) => {
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT CourseID, CourseName FROM COURSE ORDER BY CourseName`,
            [],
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

// Get All Faculty (for dropdown)
router.get('/faculty', async (req, res) => {
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT FacultyID, FirstName, LastName FROM FACULTY ORDER BY FirstName`,
            [],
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

// Get All Students List (Detailed)
router.get('/students-list', async (req, res) => {
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT st.StudentID, st.FirstName, st.LastName, st.Email, 
                    NVL(st.Program, 'CS') as Program, 
                    NVL(st.CurrentSemester, 1) as CurrentSemester,
                    TO_CHAR(st.AdmissionDate, 'YYYY-MM-DD') as AdmissionDate,
                    st.PhoneNumber, u.Password
             FROM STUDENT st
             LEFT JOIN USERS u ON st.StudentID = u.UserID
             ORDER BY st.LastName`,
            [],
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

// Get All Faculty List (Detailed)
router.get('/faculty-list', async (req, res) => {
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT f.FacultyID, f.FirstName, f.LastName, f.Email, f.Designation, d.DepartmentName
             FROM FACULTY f
             JOIN DEPARTMENT d ON f.DepartmentID = d.DepartmentID
             ORDER BY f.LastName`,
            [],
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

// Create New Section
// Create New Section
router.post('/section', async (req, res) => {
    const { courseId, facultyId, semester, year, sectionName, capacity } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        // Note: SectionID is auto-generated by trigger
        await connection.execute(
            `INSERT INTO SECTION (CourseID, FacultyID, Semester, Year, SectionName, Capacity, EnrollmentCount) 
             VALUES (:cid, :fid, :sem, :yr, :sname, :cap, 0)`,
            { 
                cid: courseId, 
                fid: facultyId || null, 
                sem: semester, 
                yr: parseInt(year), 
                sname: sectionName.toUpperCase(), 
                cap: parseInt(capacity)
            },
            { autoCommit: true }
        );
        res.json({ success: true, message: 'Section created successfully!' });
    } catch (err) {
        console.error('Error creating section:', err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get All Sections (with filters)
router.get('/sections', async (req, res) => {
    const { semester, year } = req.query;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        let query = `
            SELECT 
                s.SectionID, s.CourseID, s.Semester, s.Year, s.SectionName,
                s.Capacity, s.EnrollmentCount, s.FacultyID,
                c.CourseName, c.CreditHours,
                f.FirstName || ' ' || f.LastName as FacultyName
            FROM SECTION s
            JOIN COURSE c ON s.CourseID = c.CourseID
            LEFT JOIN FACULTY f ON s.FacultyID = f.FacultyID
            WHERE 1=1
        `;
        
        const binds = {};
        if (semester) {
            query += ' AND s.Semester = :sem';
            binds.sem = semester;
        }
        if (year) {
            query += ' AND s.Year = :yr';
            binds.yr = parseInt(year);
        }
        
        query += ' ORDER BY s.Year DESC, s.Semester, s.CourseID, s.SectionName';
        
        const result = await connection.execute(query, binds, { outFormat: 4002 });
        res.json(result.rows);
    } catch (err) {
        console.error('Error fetching sections:', err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Update Section Faculty
router.put('/section/:sectionId/faculty', async (req, res) => {
    const { sectionId } = req.params;
    const { facultyId } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        await connection.execute(
            `UPDATE SECTION SET FacultyID = :fid WHERE SectionID = :sid`,
            { fid: facultyId || null, sid: sectionId },
            { autoCommit: true }
        );
        
        res.json({ success: true, message: 'Faculty assignment updated successfully!' });
    } catch (err) {
        console.error('Error updating section faculty:', err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Update Section Capacity
router.put('/section/:sectionId/capacity', async (req, res) => {
    const { sectionId } = req.params;
    const { capacity } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        // Check if new capacity is less than current enrollment
        const checkResult = await connection.execute(
            `SELECT EnrollmentCount FROM SECTION WHERE SectionID = :sid`,
            { sid: sectionId },
            { outFormat: 4002 }
        );
        
        if (checkResult.rows.length === 0) {
            return res.status(404).json({ success: false, message: 'Section not found' });
        }
        
        const currentEnrollment = checkResult.rows[0].ENROLLMENTCOUNT || 0;
        if (parseInt(capacity) < currentEnrollment) {
            return res.status(400).json({ 
                success: false, 
                message: `Cannot set capacity below current enrollment (${currentEnrollment})` 
            });
        }
        
        await connection.execute(
            `UPDATE SECTION SET Capacity = :cap WHERE SectionID = :sid`,
            { cap: parseInt(capacity), sid: sectionId },
            { autoCommit: true }
        );
        
        res.json({ success: true, message: 'Section capacity updated successfully!' });
    } catch (err) {
        console.error('Error updating section capacity:', err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Delete Section
router.delete('/section/:sectionId', async (req, res) => {
    const { sectionId } = req.params;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        // Check if section has enrollments
        const checkResult = await connection.execute(
            `SELECT EnrollmentCount FROM SECTION WHERE SectionID = :sid`,
            { sid: sectionId },
            { outFormat: 4002 }
        );
        
        if (checkResult.rows.length === 0) {
            return res.status(404).json({ success: false, message: 'Section not found' });
        }
        
        const enrollmentCount = checkResult.rows[0].ENROLLMENTCOUNT || 0;
        
        // Delete enrollments first (CASCADE should handle this, but let's be explicit)
        if (enrollmentCount > 0) {
            await connection.execute(
                `DELETE FROM ENROLLMENT WHERE SectionID = :sid`,
                { sid: sectionId },
                { autoCommit: false }
            );
        }
        
        // Delete the section
        await connection.execute(
            `DELETE FROM SECTION WHERE SectionID = :sid`,
            { sid: sectionId },
            { autoCommit: true }
        );
        
        res.json({ 
            success: true, 
            message: `Section deleted successfully! ${enrollmentCount} enrollment(s) removed.` 
        });
    } catch (err) {
        console.error('Error deleting section:', err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Get Departments for Dropdown
router.get('/departments', async (req, res) => {
    let connection;
    try {
        connection = await db.getPool().getConnection();
        const result = await connection.execute(
            `SELECT DepartmentID, DepartmentName FROM DEPARTMENT ORDER BY DepartmentName`,
            [],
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

// Register New User (Admin Function)
router.post('/register', async (req, res) => {
    const { 
        role, userId, password, email, 
        firstName, lastName, phoneNumber,
        // Student specific
        dob, admissionDate, semester, program,
        // Faculty specific
        designation, specialization 
    } = req.body;

    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        // 1. Insert into USERS table (Authentication)
        await connection.execute(
            `INSERT INTO USERS (UserID, Password, Role, Email) VALUES (:id, :pass, :role, :email)`,
            { id: userId, pass: password, role: role, email: email },
            { autoCommit: false }
        );

        let messageSuffix = '';

        // 2. Insert into Specific Table based on Role
        if (role === 'STUDENT') {
            await connection.execute(
                `INSERT INTO STUDENT (StudentID, FirstName, LastName, Email, DateOfBirth, AdmissionDate, CurrentSemester, Program, PhoneNumber)
                 VALUES (:id, :fname, :lname, :email, TO_DATE(:dob, 'YYYY-MM-DD'), TO_DATE(:admDate, 'YYYY-MM-DD'), :sem, :program, :phone)`,
                { 
                    id: userId, fname: firstName, lname: lastName, email: email, 
                    dob: dob, admDate: admissionDate, sem: semester || 1,
                    program: program || 'CS',
                    phone: phoneNumber
                },
                { autoCommit: false }
            );
        } else if (role === 'FACULTY') {
            const defaultDeptId = 'DEPT0001'; // Default department for faculty
            
            await connection.execute(
                `INSERT INTO FACULTY (FacultyID, FirstName, LastName, Email, DepartmentID, Designation, PhoneNumber, Specialization)
                 VALUES (:id, :fname, :lname, :email, :deptId, :desig, :phone, :spec)`,
                { 
                    id: userId, fname: firstName, lname: lastName, email: email, 
                    deptId: defaultDeptId, desig: designation,
                    phone: phoneNumber, spec: specialization
                },
                { autoCommit: false }
            );

            // Check for available sections to assign (Fall 2024 default)
            if (specialization) {
                const sections = await connection.execute(
                    `SELECT SectionID FROM SECTION 
                     WHERE CourseID = :cid AND Semester = 'FALL' AND Year = 2024 
                     AND FacultyID IS NULL`,
                    [specialization],
                    { outFormat: 4002 }
                );

                if (sections.rows.length > 0) {
                    // Assign to the first available section
                    const sectionId = sections.rows[0].SectionID;
                    await connection.execute(
                        `UPDATE SECTION SET FacultyID = :fid WHERE SectionID = :sid`,
                        { fid: userId, sid: sectionId },
                        { autoCommit: false }
                    );
                    messageSuffix = ` Assigned to section ${sectionId}.`;
                } else {
                    messageSuffix = ' No available sections found for this course. Please create a new section.';
                }
            }
        }

        // Commit the transaction
        await connection.commit();

        res.json({ success: true, message: 'User registered successfully.' + messageSuffix });
    } catch (err) {
        console.error(err);
        // Rollback in case of error
        if (connection) {
            try { await connection.rollback(); } catch (e) { console.error('Rollback failed', e); }
        }
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

// Delete User
router.delete('/user/:id', async (req, res) => {
    const userId = req.params.id;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        // 1. Check if user exists and get role
        const userResult = await connection.execute(
            `SELECT Role FROM USERS WHERE UserID = :id`,
            [userId],
            { outFormat: 4002 }
        );

        if (userResult.rows.length === 0) {
            return res.status(404).json({ success: false, message: 'User not found' });
        }

        const role = userResult.rows[0].ROLE;

        // 2. Delete from Specific Table (STUDENT or FACULTY)
        // Note: ENROLLMENTs will cascade delete if Student is deleted (defined in schema)
        if (role === 'STUDENT') {
            await connection.execute(
                `DELETE FROM STUDENT WHERE StudentID = :id`,
                { id: userId },
                { autoCommit: false }
            );
        } else if (role === 'FACULTY') {
            await connection.execute(
                `DELETE FROM FACULTY WHERE FacultyID = :id`,
                { id: userId },
                { autoCommit: false }
            );
        }

        // 3. Delete from USERS table
        await connection.execute(
            `DELETE FROM USERS WHERE UserID = :id`,
            { id: userId },
            { autoCommit: false }
        );

        await connection.commit();
        res.json({ success: true, message: 'User deleted successfully' });

    } catch (err) {
        console.error(err);
        if (connection) {
            try { await connection.rollback(); } catch (e) { console.error('Rollback failed', e); }
        }
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

module.exports = router;

