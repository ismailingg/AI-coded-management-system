-- ============================================
-- User Management & Authentication Schema
-- ============================================

-- Drop table if exists
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE USERS CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

-- Create USERS table
CREATE TABLE USERS (
    UserID VARCHAR2(20) PRIMARY KEY, -- Stores StudentID (XXK-XXXX) or FacultyID (FACXXXX) or ADMIN
    Password VARCHAR2(100) NOT NULL, -- In production, this should be hashed!
    Role VARCHAR2(20) NOT NULL,      -- 'STUDENT', 'FACULTY', 'ADMIN'
    Email VARCHAR2(100),
    CreatedAt DATE DEFAULT SYSDATE,
    CONSTRAINT CHK_ROLE CHECK (Role IN ('STUDENT', 'FACULTY', 'ADMIN'))
);

-- Insert Default Admin User (You need this to log in first!)
INSERT INTO USERS (UserID, Password, Role, Email) 
VALUES ('admin', 'admin123', 'ADMIN', 'admin@university.edu');

-- Insert Sample Users (matching your existing sample data)
-- Students
INSERT INTO USERS (UserID, Password, Role, Email) VALUES ('23K-0610', 'pass123', 'STUDENT', 'syed.ahmed@university.edu');
INSERT INTO USERS (UserID, Password, Role, Email) VALUES ('23K-0518', 'eman123', 'STUDENT', 'eman.iftikhar@university.edu');
INSERT INTO USERS (UserID, Password, Role, Email) VALUES ('23K-0669', 'sara789', 'STUDENT', 'sara.iqbal@university.edu');
INSERT INTO USERS (UserID, Password, Role, Email) VALUES ('23K-0321', 'ali0000', 'STUDENT', 'ali.hassan@university.edu');
INSERT INTO USERS (UserID, Password, Role, Email) VALUES ('23K-0456', 'fatima1', 'STUDENT', 'fatima.rashid@university.edu');

-- Faculty
INSERT INTO USERS (UserID, Password, Role, Email) VALUES ('FAC0001', 'profkhan', 'FACULTY', 'ahmed.khan@university.edu');
INSERT INTO USERS (UserID, Password, Role, Email) VALUES ('FAC0002', 'mathwiz', 'FACULTY', 'sarah.williams@university.edu');
INSERT INTO USERS (UserID, Password, Role, Email) VALUES ('FAC0003', 'physali', 'FACULTY', 'muhammad.ali@university.edu');
INSERT INTO USERS (UserID, Password, Role, Email) VALUES ('FAC0004', 'engjohn', 'FACULTY', 'emily.johnson@university.edu');
INSERT INTO USERS (UserID, Password, Role, Email) VALUES ('FAC0005', 'hassanr', 'FACULTY', 'hassan.raza@university.edu');

COMMIT;
