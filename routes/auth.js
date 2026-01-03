const express = require('express');
const router = express.Router();
const db = require('../config/db');

router.post('/login', async (req, res) => {
    const { userId, password } = req.body;
    let connection;
    try {
        connection = await db.getPool().getConnection();
        
        // Simple query to check user credentials
        // WARNING: In a real app, never store passwords as plain text. Use bcrypt.
        const result = await connection.execute(
            `SELECT UserID, Role, Email FROM USERS WHERE UserID = :id AND Password = :pass`,
            [userId, password],
            { outFormat: 4002 } // Object format
        );

        if (result.rows.length > 0) {
            const user = result.rows[0];
            res.json({ success: true, user });
        } else {
            res.status(401).json({ success: false, message: 'Invalid credentials' });
        }
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: 'Server error' });
    } finally {
        if (connection) await connection.close();
    }
});

// Admin route to create new users
router.post('/create-user', async (req, res) => {
    const { adminId, newUserId, newPassword, newRole, newEmail } = req.body;
    
    // First, verify the requester is an admin (skip complex token auth for now, just check ID)
    // This is a simplified check. Real apps use sessions/JWTs.
    if (adminId !== 'admin') { 
        return res.status(403).json({ success: false, message: 'Unauthorized' });
    }

    let connection;
    try {
        connection = await db.getPool().getConnection();
        await connection.execute(
            `INSERT INTO USERS (UserID, Password, Role, Email) VALUES (:id, :pass, :role, :email)`,
            [newUserId, newPassword, newRole, newEmail]
        );
        // Auto-commit is enabled in db.js
        res.json({ success: true, message: 'User created successfully' });
    } catch (err) {
        console.error(err);
        res.status(500).json({ success: false, message: err.message });
    } finally {
        if (connection) await connection.close();
    }
});

module.exports = router;