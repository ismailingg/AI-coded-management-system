-- ============================================
-- University Course Registration & Transcript System
-- Concurrency Control Demonstration
-- Created by: Syed Ismail Ahmed (23K-0610)
-- Date: 2024
-- ============================================

-- ============================================
-- Concurrency Control Methods Demonstrated:
-- 1. Locking (Shared and Exclusive Locks)
-- 2. Timestamp Ordering
-- 3. Optimistic Concurrency Control
-- 4. Deadlock Detection and Prevention
-- ============================================

-- ============================================
-- Scenario 1: Shared Lock (Read Lock)
-- Description: Multiple transactions can read the same data simultaneously
-- ============================================

-- Session 1: Read enrollment data (shared lock)
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

SELECT /*+ LOCK TABLE ENROLLMENT IN SHARE MODE */ 
    e.EnrollmentID,
    st.StudentID,
    c.CourseID,
    e.Status
FROM 
    ENROLLMENT e
    JOIN STUDENT st ON e.StudentID = st.StudentID
    JOIN SECTION sec ON e.SectionID = sec.SectionID
    JOIN COURSE c ON sec.CourseID = c.CourseID
WHERE 
    sec.SectionID = 'SEC0001';

-- Session 2: Can also read (shared lock allows concurrent reads)
-- Run in another session simultaneously
SELECT 
    COUNT(*) AS EnrollmentCount
FROM 
    ENROLLMENT e
    JOIN SECTION sec ON e.SectionID = sec.SectionID
WHERE 
    sec.SectionID = 'SEC0001'
    AND e.Status = 'ENROLLED';

-- ============================================
-- Scenario 2: Exclusive Lock (Write Lock)
-- Description: Only one transaction can modify data at a time
-- ============================================

-- Session 1: Update enrollment (exclusive lock)
BEGIN
    SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    
    -- Lock the row for update
    SELECT EnrollmentID, Status
    INTO :v_enrollment_id, :v_status
    FROM ENROLLMENT
    WHERE EnrollmentID = 1
    FOR UPDATE NOWAIT;  -- Exclusive lock, fail immediately if locked
    
    -- Perform update
    UPDATE ENROLLMENT
    SET Status = 'DROPPED',
        ApprovalStatus = 'APPROVED'
    WHERE EnrollmentID = 1;
    
    -- Simulate long-running operation
    DBMS_LOCK.SLEEP(5);  -- Wait 5 seconds
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Transaction 1 committed.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction 1 rolled back: ' || SQLERRM);
END;
/

-- Session 2: Try to update same row (will wait or fail)
-- Run in another session within 5 seconds
BEGIN
    SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    
    -- Try to lock the same row
    SELECT EnrollmentID, Status
    INTO :v_enrollment_id, :v_status
    FROM ENROLLMENT
    WHERE EnrollmentID = 1
    FOR UPDATE WAIT 2;  -- Wait up to 2 seconds for lock
    
    UPDATE ENROLLMENT
    SET Status = 'ENROLLED'
    WHERE EnrollmentID = 1;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Transaction 2 committed.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction 2 rolled back: ' || SQLERRM);
END;
/

-- ============================================
-- Scenario 3: Deadlock Demonstration
-- Description: Two transactions waiting for each other
-- ============================================

-- Session 1: Lock row in ENROLLMENT, then try to lock GRADE
BEGIN
    SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    
    -- Lock enrollment
    SELECT EnrollmentID
    INTO :v_enrollment_id
    FROM ENROLLMENT
    WHERE EnrollmentID = 1
    FOR UPDATE;
    
    DBMS_LOCK.SLEEP(2);  -- Wait
    
    -- Try to lock related grade
    SELECT GradeID
    INTO :v_grade_id
    FROM GRADE
    WHERE EnrollmentID = 1
    FOR UPDATE;
    
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Deadlock detected: ' || SQLERRM);
END;
/

-- Session 2: Lock row in GRADE, then try to lock ENROLLMENT (opposite order)
BEGIN
    SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    
    -- Lock grade first (opposite order)
    SELECT GradeID
    INTO :v_grade_id
    FROM GRADE
    WHERE EnrollmentID = 1
    FOR UPDATE;
    
    DBMS_LOCK.SLEEP(2);  -- Wait
    
    -- Try to lock related enrollment
    SELECT EnrollmentID
    INTO :v_enrollment_id
    FROM ENROLLMENT
    WHERE EnrollmentID = 1
    FOR UPDATE;
    
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Deadlock detected: ' || SQLERRM);
END;
/

-- ============================================
-- Scenario 4: Lost Update Problem
-- Description: Demonstrates lost update without proper locking
-- ============================================

-- Session 1: Read and update enrollment count
DECLARE
    v_count NUMBER;
BEGIN
    SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
    
    -- Read current count
    SELECT EnrollmentCount
    INTO v_count
    FROM SECTION
    WHERE SectionID = 'SEC0001';
    
    DBMS_OUTPUT.PUT_LINE('Session 1 read count: ' || v_count);
    
    -- Simulate delay
    DBMS_LOCK.SLEEP(3);
    
    -- Update count (lost update if concurrent)
    UPDATE SECTION
    SET EnrollmentCount = v_count + 1
    WHERE SectionID = 'SEC0001';
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Session 1 updated count.');
END;
/

-- Session 2: Read and update enrollment count concurrently
DECLARE
    v_count NUMBER;
BEGIN
    SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
    
    -- Read current count (may read same value as Session 1)
    SELECT EnrollmentCount
    INTO v_count
    FROM SECTION
    WHERE SectionID = 'SEC0001';
    
    DBMS_OUTPUT.PUT_LINE('Session 2 read count: ' || v_count);
    
    -- Update count (lost update)
    UPDATE SECTION
    SET EnrollmentCount = v_count + 1
    WHERE SectionID = 'SEC0001';
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Session 2 updated count.');
END;
/

-- ============================================
-- Scenario 5: Lost Update Prevention with Locking
-- Description: Uses FOR UPDATE to prevent lost updates
-- ============================================

-- Session 1: Lock and update with FOR UPDATE
DECLARE
    v_count NUMBER;
BEGIN
    SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    
    -- Lock row for update
    SELECT EnrollmentCount
    INTO v_count
    FROM SECTION
    WHERE SectionID = 'SEC0001'
    FOR UPDATE;
    
    DBMS_OUTPUT.PUT_LINE('Session 1 locked and read count: ' || v_count);
    
    -- Simulate delay
    DBMS_LOCK.SLEEP(3);
    
    -- Update count
    UPDATE SECTION
    SET EnrollmentCount = v_count + 1
    WHERE SectionID = 'SEC0001';
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Session 1 updated count.');
END;
/

-- Session 2: Must wait for lock
DECLARE
    v_count NUMBER;
BEGIN
    SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    
    -- Try to lock (will wait for Session 1)
    SELECT EnrollmentCount
    INTO v_count
    FROM SECTION
    WHERE SectionID = 'SEC0001'
    FOR UPDATE WAIT 5;  -- Wait up to 5 seconds
    
    DBMS_OUTPUT.PUT_LINE('Session 2 locked and read count: ' || v_count);
    
    -- Update count (with correct value)
    UPDATE SECTION
    SET EnrollmentCount = v_count + 1
    WHERE SectionID = 'SEC0001';
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Session 2 updated count.');
END;
/

-- ============================================
-- Scenario 6: Phantom Read Problem
-- Description: Demonstrates phantom reads in different isolation levels
-- ============================================

-- Session 1: Read enrollments
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

SELECT COUNT(*) AS EnrollmentCount
FROM ENROLLMENT e
JOIN SECTION sec ON e.SectionID = sec.SectionID
WHERE sec.SectionID = 'SEC0001'
  AND e.Status = 'ENROLLED';

-- Session 2: Insert new enrollment (phantom read)
INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
VALUES ('23K-0321', 'SEC0001', SYSDATE, 'ENROLLED', 'APPROVED');

COMMIT;

-- Session 1: Read again (may see different count - phantom read)
SELECT COUNT(*) AS EnrollmentCount
FROM ENROLLMENT e
JOIN SECTION sec ON e.SectionID = sec.SectionID
WHERE sec.SectionID = 'SEC0001'
  AND e.Status = 'ENROLLED';

-- ============================================
-- Scenario 7: Serializable Isolation Level
-- Description: Prevents phantom reads with serializable isolation
-- ============================================

-- Session 1: Serializable transaction
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

SELECT COUNT(*) AS EnrollmentCount
FROM ENROLLMENT e
JOIN SECTION sec ON e.SectionID = sec.SectionID
WHERE sec.SectionID = 'SEC0001'
  AND e.Status = 'ENROLLED';

-- Session 2: Try to insert (may be blocked or cause error)
BEGIN
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES ('23K-0456', 'SEC0001', SYSDATE, 'ENROLLED', 'APPROVED');
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Serialization conflict: ' || SQLERRM);
END;
/

-- Session 1: Commit (allows Session 2 to proceed)
COMMIT;

-- ============================================
-- Scenario 8: Optimistic Concurrency Control
-- Description: Uses version/timestamp for optimistic locking
-- ============================================

-- Assume we add a Version column to SECTION table:
-- ALTER TABLE SECTION ADD (Version NUMBER DEFAULT 1);

-- Session 1: Optimistic update
DECLARE
    v_section_id VARCHAR2(15) := 'SEC0001';
    v_old_version NUMBER;
    v_new_version NUMBER;
BEGIN
    -- Read current version
    SELECT Version, EnrollmentCount
    INTO v_old_version, :v_enrollment_count
    FROM SECTION
    WHERE SectionID = v_section_id;
    
    -- Simulate delay
    DBMS_LOCK.SLEEP(2);
    
    -- Update with version check
    UPDATE SECTION
    SET EnrollmentCount = EnrollmentCount + 1,
        Version = Version + 1
    WHERE SectionID = v_section_id
      AND Version = v_old_version;  -- Optimistic check
    
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20027, 'Optimistic lock failed - row was modified.');
    END IF;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Optimistic update successful.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Optimistic update failed: ' || SQLERRM);
END;
/

-- ============================================
-- Scenario 9: Row-Level Locking Demonstration
-- Description: Locks specific rows, not entire table
-- ============================================

-- Session 1: Lock specific enrollment rows
BEGIN
    SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
    
    -- Lock multiple rows for update
    SELECT EnrollmentID, Status
    BULK COLLECT INTO :v_enrollment_ids, :v_statuses
    FROM ENROLLMENT
    WHERE SectionID = 'SEC0001'
      AND Status = 'ENROLLED'
    FOR UPDATE NOWAIT;  -- Lock all matching rows
    
    -- Update locked rows
    UPDATE ENROLLMENT
    SET ApprovalStatus = 'APPROVED'
    WHERE SectionID = 'SEC0001'
      AND Status = 'ENROLLED';
    
    COMMIT;
END;
/

-- Session 2: Can still access other rows
SELECT EnrollmentID, Status
FROM ENROLLMENT
WHERE SectionID = 'SEC0002'  -- Different section
  AND Status = 'ENROLLED'
FOR UPDATE NOWAIT;  -- This should succeed

-- ============================================
-- Concurrency Control Summary
-- ============================================
-- Isolation Levels:
-- 1. READ UNCOMMITTED: Not supported in Oracle
-- 2. READ COMMITTED: Default in Oracle, prevents dirty reads
-- 3. SERIALIZABLE: Prevents phantom reads, ensures consistency
-- 
-- Lock Types:
-- 1. Shared Lock (READ): Multiple readers allowed
-- 2. Exclusive Lock (WRITE): Only one writer allowed
-- 3. Row-Level Locking: Lock specific rows
-- 4. Table-Level Locking: Lock entire table
-- 
-- Concurrency Issues Addressed:
-- 1. Lost Update: Prevented with FOR UPDATE
-- 2. Dirty Read: Prevented with READ COMMITTED
-- 3. Phantom Read: Prevented with SERIALIZABLE
-- 4. Deadlock: Detected and resolved by Oracle
-- ============================================

