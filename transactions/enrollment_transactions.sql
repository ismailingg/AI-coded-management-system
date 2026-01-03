-- ============================================
-- University Course Registration & Transcript System
-- Transaction Examples: Enrollment
-- Created by: Syed Ismail Ahmed (23K-0610)
-- Date: 2024
-- ============================================

-- ============================================
-- Transaction 1: Student Course Registration
-- Description: Demonstrates transaction with COMMIT
-- ACID Properties: Atomicity, Consistency, Isolation, Durability
-- ============================================

-- Start transaction
SET TRANSACTION NAME 'Student_Registration';

BEGIN
    -- Register student for a course
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES ('23K-0610', 'SEC0006', SYSDATE, 'ENROLLED', 'PENDING');
    
    -- Update enrollment count (should be done via trigger, but shown here for demonstration)
    -- UPDATE SECTION SET EnrollmentCount = EnrollmentCount + 1 WHERE SectionID = 'SEC0006';
    
    -- Commit the transaction
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Transaction committed: Student enrolled successfully.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || SQLERRM);
        RAISE;
END;
/

-- ============================================
-- Transaction 2: Student Course Drop with Rollback
-- Description: Demonstrates transaction with ROLLBACK on error
-- ============================================

BEGIN
    -- Drop course enrollment
    UPDATE ENROLLMENT
    SET Status = 'DROPPED',
        ApprovalStatus = 'APPROVED'
    WHERE StudentID = '23K-0610'
      AND SectionID = 'SEC0006'
      AND Status = 'ENROLLED';
    
    -- Simulate error condition
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20020, 'No enrollment found to drop.');
    END IF;
    
    -- Update enrollment count
    -- UPDATE SECTION SET EnrollmentCount = EnrollmentCount - 1 WHERE SectionID = 'SEC0006';
    
    -- Commit the transaction
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Transaction committed: Course dropped successfully.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || SQLERRM);
        RAISE;
END;
/

-- ============================================
-- Transaction 3: Batch Enrollment with Savepoint
-- Description: Demonstrates savepoint usage for partial rollback
-- ============================================

BEGIN
    -- Create savepoint
    SAVEPOINT before_enrollment;
    
    -- First enrollment
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES ('23K-0518', 'SEC0006', SYSDATE, 'ENROLLED', 'PENDING');
    
    DBMS_OUTPUT.PUT_LINE('First enrollment successful.');
    
    -- Create another savepoint
    SAVEPOINT after_first;
    
    -- Second enrollment
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES ('23K-0669', 'SEC0006', SYSDATE, 'ENROLLED', 'PENDING');
    
    DBMS_OUTPUT.PUT_LINE('Second enrollment successful.');
    
    -- Simulate error or condition that requires rollback to savepoint
    -- ROLLBACK TO SAVEPOINT after_first;  -- Uncomment to test partial rollback
    
    -- Commit the transaction
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Transaction committed: Both enrollments successful.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO SAVEPOINT before_enrollment;
        DBMS_OUTPUT.PUT_LINE('Transaction rolled back to savepoint: ' || SQLERRM);
        COMMIT;  -- Commit the rollback
        RAISE;
END;
/

-- ============================================
-- Transaction 4: Course Registration with Validation
-- Description: Validates prerequisites and capacity before enrollment
-- ============================================

DECLARE
    v_student_id VARCHAR2(10) := '23K-0610';
    v_section_id VARCHAR2(15) := 'SEC0007';
    v_course_id VARCHAR2(10);
    v_capacity NUMBER;
    v_enrollment_count NUMBER;
    v_prereq_count NUMBER;
    v_completed_prereq_count NUMBER;
BEGIN
    -- Start transaction
    SET TRANSACTION NAME 'Registration_With_Validation';
    
    -- Get course and section information
    SELECT sec.CourseID, sec.Capacity, sec.EnrollmentCount
    INTO v_course_id, v_capacity, v_enrollment_count
    FROM SECTION sec
    WHERE sec.SectionID = v_section_id;
    
    -- Check capacity
    IF v_enrollment_count >= v_capacity THEN
        RAISE_APPLICATION_ERROR(-20021, 'Section is at full capacity.');
    END IF;
    
    -- Check prerequisites (simplified check)
    SELECT COUNT(*)
    INTO v_prereq_count
    FROM PREREQUISITE
    WHERE CourseID = v_course_id;
    
    IF v_prereq_count > 0 THEN
        -- Check if student has completed prerequisites
        SELECT COUNT(*)
        INTO v_completed_prereq_count
        FROM PREREQUISITE prereq
        JOIN ENROLLMENT e ON e.StudentID = v_student_id
        JOIN SECTION sec_prereq ON e.SectionID = sec_prereq.SectionID
        JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
        WHERE prereq.CourseID = v_course_id
          AND sec_prereq.CourseID = prereq.PrerequisiteID
          AND e.Status = 'COMPLETED';
        
        IF v_completed_prereq_count < v_prereq_count THEN
            RAISE_APPLICATION_ERROR(-20022, 'Prerequisites not met.');
        END IF;
    END IF;
    
    -- If all validations pass, proceed with enrollment
    INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
    VALUES (v_student_id, v_section_id, SYSDATE, 'ENROLLED', 'PENDING');
    
    -- Commit the transaction
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Transaction committed: Enrollment successful after validation.');
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction rolled back: Section not found.');
        RAISE;
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || SQLERRM);
        RAISE;
END;
/

-- ============================================
-- Transaction 5: Multiple Course Registration (Atomic)
-- Description: Registers student for multiple courses atomically
-- ============================================

DECLARE
    v_student_id VARCHAR2(10) := '23K-0610';
    v_sections SYS.ODCIVARCHAR2LIST := SYS.ODCIVARCHAR2LIST('SEC0006', 'SEC0007');
    v_success_count NUMBER := 0;
BEGIN
    -- Start transaction
    SET TRANSACTION NAME 'Multiple_Course_Registration';
    
    -- Register for multiple courses
    FOR i IN 1..v_sections.COUNT LOOP
        BEGIN
            INSERT INTO ENROLLMENT (StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus)
            VALUES (v_student_id, v_sections(i), SYSDATE, 'ENROLLED', 'PENDING');
            
            v_success_count := v_success_count + 1;
            DBMS_OUTPUT.PUT_LINE('Enrolled in section: ' || v_sections(i));
        EXCEPTION
            WHEN DUP_VAL_ON_INDEX THEN
                DBMS_OUTPUT.PUT_LINE('Already enrolled in section: ' || v_sections(i));
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Error enrolling in section ' || v_sections(i) || ': ' || SQLERRM);
                RAISE;
        END;
    END LOOP;
    
    -- Commit only if all enrollments successful
    IF v_success_count = v_sections.COUNT THEN
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Transaction committed: All enrollments successful.');
    ELSE
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction rolled back: Not all enrollments succeeded.');
        RAISE_APPLICATION_ERROR(-20023, 'Partial enrollment failure.');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || SQLERRM);
        RAISE;
END;
/

-- ============================================
-- Transaction 6: Enrollment Approval Process
-- Description: Approves pending enrollments atomically
-- ============================================

DECLARE
    v_enrollment_ids SYS.ODCINUMBERLIST := SYS.ODCINUMBERLIST(1, 2, 3);
    v_approved_count NUMBER := 0;
BEGIN
    -- Start transaction
    SET TRANSACTION NAME 'Enrollment_Approval';
    
    -- Approve multiple enrollments
    FOR i IN 1..v_enrollment_ids.COUNT LOOP
        UPDATE ENROLLMENT
        SET ApprovalStatus = 'APPROVED'
        WHERE EnrollmentID = v_enrollment_ids(i)
          AND ApprovalStatus = 'PENDING';
        
        IF SQL%ROWCOUNT > 0 THEN
            v_approved_count := v_approved_count + 1;
            DBMS_OUTPUT.PUT_LINE('Approved enrollment: ' || v_enrollment_ids(i));
        ELSE
            DBMS_OUTPUT.PUT_LINE('Enrollment not found or not pending: ' || v_enrollment_ids(i));
        END IF;
    END LOOP;
    
    -- Commit the transaction
    COMMIT;
    
    DBMS_OUTPUT.PUT_LINE('Transaction committed: Approved ' || v_approved_count || ' enrollments.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || SQLERRM);
        RAISE;
END;
/

-- ============================================
-- Transaction Examples Complete
-- ============================================
-- Summary of Transactions:
-- 1. Basic registration with COMMIT
-- 2. Course drop with ROLLBACK on error
-- 3. Batch enrollment with SAVEPOINT
-- 4. Registration with validation (prerequisites and capacity)
-- 5. Multiple course registration (atomic)
-- 6. Enrollment approval process
-- 
-- ACID Properties Demonstrated:
-- - Atomicity: All-or-nothing execution
-- - Consistency: Database constraints maintained
-- - Isolation: Concurrent transactions don't interfere
-- - Durability: Committed changes are permanent
-- ============================================

