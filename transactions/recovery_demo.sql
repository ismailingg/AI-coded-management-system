-- ============================================
-- University Course Registration & Transcript System
-- Recovery Demonstration
-- Created by: Sara Iqbal (23K-0669)
-- Date: 2024
-- ============================================

-- ============================================
-- Recovery Techniques Demonstrated:
-- 1. Transaction Rollback on Failure
-- 2. Savepoint and Partial Rollback
-- 3. Point-in-Time Recovery Simulation
-- 4. Undo/Redo Log Demonstration
-- 5. Crash Recovery Simulation
-- ============================================

-- ============================================
-- Scenario 1: Transaction Rollback on Error
-- Description: Demonstrates automatic rollback on failure
-- ============================================

BEGIN
    SET TRANSACTION NAME 'Recovery_Rollback_Demo';
    
    -- Begin transaction
    DBMS_OUTPUT.PUT_LINE('Starting transaction...');
    
    -- First operation: successful
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES ('23K-0610', 'SEC0006', SYSDATE, 'ENROLLED', 'PENDING');
    
    DBMS_OUTPUT.PUT_LINE('First enrollment inserted.');
    
    -- Second operation: will cause error (duplicate or constraint violation)
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES ('23K-0610', 'SEC0006', SYSDATE, 'ENROLLED', 'PENDING');
    
    DBMS_OUTPUT.PUT_LINE('Second enrollment inserted.');
    
    -- Commit (will not be reached)
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Transaction committed.');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        -- Rollback all changes
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction rolled back due to duplicate enrollment.');
        DBMS_OUTPUT.PUT_LINE('All changes have been undone.');
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || SQLERRM);
END;
/

-- Verify rollback: Check that no enrollments were inserted
SELECT COUNT(*) AS EnrollmentCount
FROM ENROLLMENT
WHERE StudentID = '23K-0610' AND SectionID = 'SEC0006';

-- ============================================
-- Scenario 2: Savepoint and Partial Rollback
-- Description: Demonstrates partial rollback using savepoints
-- ============================================

BEGIN
    SET TRANSACTION NAME 'Recovery_Savepoint_Demo';
    
    -- First operation
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES ('23K-0518', 'SEC0006', SYSDATE, 'ENROLLED', 'PENDING');
    
    DBMS_OUTPUT.PUT_LINE('First enrollment inserted.');
    
    -- Create savepoint
    SAVEPOINT after_first_enrollment;
    
    -- Second operation
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES ('23K-0669', 'SEC0006', SYSDATE, 'ENROLLED', 'PENDING');
    
    DBMS_OUTPUT.PUT_LINE('Second enrollment inserted.');
    
    -- Create another savepoint
    SAVEPOINT after_second_enrollment;
    
    -- Third operation: simulate error
    BEGIN
        INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
        VALUES ('23K-0321', 'INVALID_SECTION', SYSDATE, 'ENROLLED', 'PENDING');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error in third enrollment: ' || SQLERRM);
            -- Rollback to savepoint (keeps first two enrollments)
            ROLLBACK TO SAVEPOINT after_second_enrollment;
            DBMS_OUTPUT.PUT_LINE('Rolled back to savepoint. First two enrollments preserved.');
    END;
    
    -- Commit remaining changes
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Transaction committed with partial rollback.');
END;
/

-- Verify: First two enrollments should exist
SELECT EnrollmentID, StudentID, SectionID, Status
FROM ENROLLMENT
WHERE SectionID = 'SEC0006'
  AND StudentID IN ('23K-0518', '23K-0669')
ORDER BY EnrollmentID;

-- ============================================
-- Scenario 3: Simulated Crash Recovery
-- Description: Demonstrates recovery after simulated crash
-- ============================================

-- Step 1: Create a checkpoint (simulated)
DECLARE
    v_checkpoint_time TIMESTAMP;
BEGIN
    v_checkpoint_time := SYSTIMESTAMP;
    DBMS_OUTPUT.PUT_LINE('Checkpoint created at: ' || TO_CHAR(v_checkpoint_time));
    
    -- Store checkpoint info (in practice, this would be in control file)
    -- For demonstration, we'll use a simple log message
    INSERT INTO USER_SOURCE (NAME, TYPE, LINE, TEXT)
    VALUES ('CHECKPOINT_LOG', 'DEMO', 1, TO_CHAR(v_checkpoint_time));
    COMMIT;
END;
/

-- Step 2: Perform some operations
BEGIN
    SET TRANSACTION NAME 'Crash_Recovery_Demo';
    
    -- Operation 1: Successful
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES ('23K-0456', 'SEC0007', SYSDATE, 'ENROLLED', 'PENDING');
    
    DBMS_OUTPUT.PUT_LINE('Operation 1 completed.');
    
    -- Simulate crash before commit
    -- In real scenario, database would crash here
    -- For demo, we'll force an error
    RAISE_APPLICATION_ERROR(-20028, 'Simulated database crash');
    
    -- This would not be reached in real crash
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        -- Simulate crash recovery: undo uncommitted transactions
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Crash detected. Performing recovery...');
        DBMS_OUTPUT.PUT_LINE('Recovery complete: Uncommitted transaction rolled back.');
END;
/

-- Step 3: Verify recovery
-- Enrollment should not exist after rollback
SELECT COUNT(*) AS EnrollmentCount
FROM ENROLLMENT
WHERE StudentID = '23K-0456' AND SectionID = 'SEC0007';
-- Should return 0

-- ============================================
-- Scenario 4: Point-in-Time Recovery Simulation
-- Description: Demonstrates recovery to a specific point in time
-- ============================================

-- Step 1: Record current state
CREATE OR REPLACE VIEW V_ENROLLMENT_SNAPSHOT AS
SELECT 
    EnrollmentID,
    StudentID,
    SectionID,
    Status,
    ApprovalStatus,
    EnrollmentDate
FROM ENROLLMENT;

-- Take snapshot at T1
INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
VALUES ('23K-0321', 'SEC0007', SYSDATE, 'ENROLLED', 'PENDING');

COMMIT;
-- T1: Enrollment created

-- Step 2: More operations
UPDATE ENROLLMENT
SET ApprovalStatus = 'APPROVED'
WHERE StudentID = '23K-0321' AND SectionID = 'SEC0007';

COMMIT;
-- T2: Enrollment approved

-- Step 3: Simulate need for point-in-time recovery to T1
-- (Undo changes made after T1)
BEGIN
    DBMS_OUTPUT.PUT_LINE('Point-in-time recovery to T1...');
    
    -- Rollback operations after T1
    UPDATE ENROLLMENT
    SET ApprovalStatus = 'PENDING'
    WHERE StudentID = '23K-0321' 
      AND SectionID = 'SEC0007'
      AND ApprovalStatus = 'APPROVED';
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Point-in-time recovery complete.');
END;
/

-- Verify: Status should be back to PENDING
SELECT EnrollmentID, StudentID, SectionID, Status, ApprovalStatus
FROM ENROLLMENT
WHERE StudentID = '23K-0321' AND SectionID = 'SEC0007';

-- ============================================
-- Scenario 5: Undo Log Demonstration
-- Description: Shows how undo information is used for rollback
-- ============================================

-- Step 1: Check undo information (Oracle maintains this automatically)
SELECT 
    SEGMENT_NAME,
    TABLESPACE_NAME,
    BYTES / 1024 / 1024 AS SIZE_MB
FROM USER_SEGMENTS
WHERE SEGMENT_TYPE = 'TYPE2 UNDO';

-- Step 2: Perform operations that generate undo
BEGIN
    SET TRANSACTION NAME 'Undo_Log_Demo';
    
    -- Multiple updates generating undo
    UPDATE ENROLLMENT
    SET Status = 'DROPPED'
    WHERE EnrollmentID = 1;
    
    UPDATE ENROLLMENT
    SET Status = 'DROPPED'
    WHERE EnrollmentID = 2;
    
    -- Check undo statistics
    SELECT 
        t.USED_UBLK AS UsedUndoBlocks,
        t.USED_UREC AS UsedUndoRecords
    FROM V$TRANSACTION t
    WHERE t.SES_ADDR = SYS_CONTEXT('USERENV', 'SESSION_ADDR');
    
    -- Rollback (uses undo log)
    ROLLBACK;
    
    DBMS_OUTPUT.PUT_LINE('Transaction rolled back using undo log.');
END;
/

-- Verify: Original values restored
SELECT EnrollmentID, Status
FROM ENROLLMENT
WHERE EnrollmentID IN (1, 2);

-- ============================================
-- Scenario 6: Redo Log Demonstration
-- Description: Shows how redo logs are used for recovery
-- ============================================

-- Note: Oracle automatically maintains redo logs
-- This is a conceptual demonstration

-- Step 1: Perform operations (automatically logged to redo)
BEGIN
    SET TRANSACTION NAME 'Redo_Log_Demo';
    
    -- Operations that generate redo
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES ('23K-0456', 'SEC0007', SYSDATE, 'ENROLLED', 'PENDING');
    
    UPDATE ENROLLMENT
    SET ApprovalStatus = 'APPROVED'
    WHERE StudentID = '23K-0456' AND SectionID = 'SEC0007';
    
    -- Commit writes to redo log
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Changes committed and written to redo log.');
END;
/

-- Step 2: Check redo log information
SELECT 
    GROUP#,
    MEMBER,
    BYTES / 1024 / 1024 AS SIZE_MB,
    STATUS
FROM V$LOGFILE
ORDER BY GROUP#;

-- ============================================
-- Scenario 7: Media Recovery Simulation
-- Description: Demonstrates recovery after media failure
-- ============================================

-- Step 1: Create backup (simulated)
BEGIN
    DBMS_OUTPUT.PUT_LINE('Creating backup...');
    -- In practice: RMAN backup or data export
    -- For demo: Export current state
    EXECUTE IMMEDIATE 'CREATE TABLE ENROLLMENT_BACKUP AS SELECT * FROM ENROLLMENT';
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Backup created.');
END;
/

-- Step 2: Simulate data corruption/failure
BEGIN
    -- Simulate accidental deletion
    DELETE FROM ENROLLMENT
    WHERE EnrollmentID BETWEEN 10 AND 12;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Data loss simulated.');
END;
/

-- Step 3: Restore from backup
BEGIN
    DBMS_OUTPUT.PUT_LINE('Performing media recovery...');
    
    -- Restore lost data from backup
    INSERT INTO ENROLLMENT (EnrollmentID, StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    SELECT EnrollmentID, StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus
    FROM ENROLLMENT_BACKUP
    WHERE EnrollmentID BETWEEN 10 AND 12
      AND EnrollmentID NOT IN (SELECT EnrollmentID FROM ENROLLMENT);
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Media recovery complete.');
END;
/

-- Verify: Data restored
SELECT COUNT(*) AS RestoredCount
FROM ENROLLMENT
WHERE EnrollmentID BETWEEN 10 AND 12;

-- Cleanup backup table
-- DROP TABLE ENROLLMENT_BACKUP;

-- ============================================
-- Scenario 8: Flashback Recovery
-- Description: Demonstrates Oracle Flashback technology
-- ============================================

-- Note: Flashback requires specific Oracle features
-- This is a conceptual demonstration

-- Step 1: Enable flashback (requires DBA privileges)
-- ALTER DATABASE FLASHBACK ON;

-- Step 2: Perform operations
INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
VALUES ('23K-0789', 'SEC0007', SYSDATE, 'ENROLLED', 'PENDING');

COMMIT;

-- Step 3: Flashback query (view data at a point in time)
SELECT 
    EnrollmentID,
    StudentID,
    SectionID,
    Status,
    EnrollmentDate
FROM ENROLLMENT
AS OF TIMESTAMP SYSTIMESTAMP - INTERVAL '1' MINUTE
WHERE StudentID = '23K-0789';

-- Step 4: Flashback table (restore table to point in time)
-- FLASHBACK TABLE ENROLLMENT TO TIMESTAMP (SYSTIMESTAMP - INTERVAL '5' MINUTE);

-- ============================================
-- Recovery Techniques Summary
-- ============================================
-- 1. Transaction Rollback: Automatic on error
-- 2. Savepoint Rollback: Partial undo
-- 3. Crash Recovery: Automatic on database restart
-- 4. Point-in-Time Recovery: Restore to specific time
-- 5. Media Recovery: Restore from backup
-- 6. Flashback Recovery: Oracle-specific feature
-- 
-- Recovery Logs:
-- - Undo Log: Used for rollback and read consistency
-- - Redo Log: Used for forward recovery and durability
-- - Archive Log: Used for point-in-time recovery
-- ============================================

