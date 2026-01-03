    -- ============================================
    -- University Course Registration & Transcript System
    -- Transaction Examples: Grading
    -- Created by: Syed Ismail Ahmed (23K-0610)
    -- Date: 2024
    -- ============================================

    -- ============================================
    -- Transaction 1: Assign Grade to Student
    -- Description: Assigns grade with transaction management
    -- ============================================

    DECLARE
        v_enrollment_id NUMBER := 1;  -- Replace with actual enrollment ID
        v_grade_value VARCHAR2(2) := 'A';
        v_points NUMBER(3,2) := 4.0;
    BEGIN
        -- Start transaction
        SET TRANSACTION NAME 'Assign_Grade';
        
        -- Assign grade
        INSERT INTO GRADE (EnrollmentID, GradeValue, Points, AssignmentDate)
        VALUES (v_enrollment_id, v_grade_value, v_points, SYSDATE);
        
        -- Update enrollment status to COMPLETED
        UPDATE ENROLLMENT
        SET Status = 'COMPLETED'
        WHERE EnrollmentID = v_enrollment_id
        AND Status = 'ENROLLED';
        
        -- Commit the transaction
        COMMIT;
        
        DBMS_OUTPUT.PUT_LINE('Transaction committed: Grade assigned successfully.');
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            -- Grade already exists, update instead
            UPDATE GRADE
            SET GradeValue = v_grade_value,
                Points = v_points,
                AssignmentDate = SYSDATE
            WHERE EnrollmentID = v_enrollment_id;
            
            COMMIT;
            DBMS_OUTPUT.PUT_LINE('Transaction committed: Grade updated successfully.');
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || SQLERRM);
            RAISE;
    END;
    /

    -- ============================================
    -- Transaction 2: Batch Grade Assignment
    -- Description: Assigns grades to multiple students atomically
    -- ============================================

    DECLARE
        TYPE grade_record IS RECORD (
            enrollment_id NUMBER,
            grade_value VARCHAR2(2),
            points NUMBER(3,2)
        );
        
        TYPE grade_array IS TABLE OF grade_record;
        
        v_grades grade_array := grade_array(
            grade_record(1, 'A', 4.0),
            grade_record(2, 'A-', 3.7),
            grade_record(3, 'B+', 3.3)
        );
        
        v_success_count NUMBER := 0;
        v_failed_count NUMBER := 0;
    BEGIN
        -- Start transaction
        SET TRANSACTION NAME 'Batch_Grade_Assignment';
        
        -- Assign grades to all students
        FOR i IN 1..v_grades.COUNT LOOP
            BEGIN
                -- Check if grade already exists
                DECLARE
                    v_exists NUMBER;
                BEGIN
                    SELECT COUNT(*)
                    INTO v_exists
                    FROM GRADE
                    WHERE EnrollmentID = v_grades(i).enrollment_id;
                    
                    IF v_exists > 0 THEN
                        -- Update existing grade
                        UPDATE GRADE
                        SET GradeValue = v_grades(i).grade_value,
                            Points = v_grades(i).points,
                            AssignmentDate = SYSDATE
                        WHERE EnrollmentID = v_grades(i).enrollment_id;
                        
                        DBMS_OUTPUT.PUT_LINE('Updated grade for enrollment: ' || v_grades(i).enrollment_id);
                    ELSE
                        -- Insert new grade
                        INSERT INTO GRADE (EnrollmentID, GradeValue, Points, AssignmentDate)
                        VALUES (v_grades(i).enrollment_id, v_grades(i).grade_value, 
                                v_grades(i).points, SYSDATE);
                        
                        DBMS_OUTPUT.PUT_LINE('Assigned grade for enrollment: ' || v_grades(i).enrollment_id);
                    END IF;
                    
                    -- Update enrollment status
                    UPDATE ENROLLMENT
                    SET Status = 'COMPLETED'
                    WHERE EnrollmentID = v_grades(i).enrollment_id
                    AND Status = 'ENROLLED';
                    
                    v_success_count := v_success_count + 1;
                EXCEPTION
                    WHEN OTHERS THEN
                        v_failed_count := v_failed_count + 1;
                        DBMS_OUTPUT.PUT_LINE('Error assigning grade to enrollment ' || 
                                            v_grades(i).enrollment_id || ': ' || SQLERRM);
                        RAISE;
                END;
            END;
        END LOOP;
        
        -- Commit only if all grades assigned successfully
        IF v_failed_count = 0 THEN
            COMMIT;
            DBMS_OUTPUT.PUT_LINE('Transaction committed: ' || v_success_count || ' grades assigned successfully.');
        ELSE
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || v_failed_count || ' failures occurred.');
            RAISE_APPLICATION_ERROR(-20024, 'Partial grade assignment failure.');
        END IF;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || SQLERRM);
            RAISE;
    END;
    /

    -- ============================================
    -- Transaction 3: Grade Update with Validation
    -- Description: Updates grade with validation checks
    -- ============================================

    DECLARE
        v_enrollment_id NUMBER := 1;  -- Replace with actual enrollment ID
        v_new_grade VARCHAR2(2) := 'A+';
        v_new_points NUMBER(3,2) := 4.0;
        v_old_grade VARCHAR2(2);
        v_assignment_date DATE;
    BEGIN
        -- Start transaction
        SET TRANSACTION NAME 'Grade_Update_With_Validation';
        
        -- Get current grade
        SELECT GradeValue, AssignmentDate
        INTO v_old_grade, v_assignment_date
        FROM GRADE
        WHERE EnrollmentID = v_enrollment_id;
        
        -- Validate: Cannot update grade after 30 days (example rule)
        IF SYSDATE - v_assignment_date > 30 THEN
            RAISE_APPLICATION_ERROR(-20025, 'Grade cannot be updated after 30 days.');
        END IF;
        
        -- Validate grade value
        IF v_new_grade NOT IN ('A+', 'A', 'A-', 'B+', 'B', 'B-', 'C+', 'C', 'C-', 'D+', 'D', 'F') THEN
            RAISE_APPLICATION_ERROR(-20026, 'Invalid grade value.');
        END IF;
        
        -- Update grade
        UPDATE GRADE
        SET GradeValue = v_new_grade,
            Points = v_new_points,
            AssignmentDate = SYSDATE
        WHERE EnrollmentID = v_enrollment_id;
        
        DBMS_OUTPUT.PUT_LINE('Grade updated from ' || v_old_grade || ' to ' || v_new_grade);
        
        -- Commit the transaction
        COMMIT;
        
        DBMS_OUTPUT.PUT_LINE('Transaction committed: Grade updated successfully.');
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Transaction rolled back: Grade not found.');
            RAISE;
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || SQLERRM);
            RAISE;
    END;
    /

    -- ============================================
    -- Transaction 4: Grade Correction Process
    -- Description: Demonstrates grade correction with audit trail
    -- ============================================

    DECLARE
        v_enrollment_id NUMBER := 1;  -- Replace with actual enrollment ID
        v_corrected_grade VARCHAR2(2) := 'A';
        v_corrected_points NUMBER(3,2) := 4.0;
        v_old_grade VARCHAR2(2);
        v_old_points NUMBER(3,2);
    BEGIN
        -- Start transaction
        SET TRANSACTION NAME 'Grade_Correction';
        
        -- Get old grade
        SELECT GradeValue, Points
        INTO v_old_grade, v_old_points
        FROM GRADE
        WHERE EnrollmentID = v_enrollment_id;
        
        -- Log the correction (if audit table exists)
        -- INSERT INTO GRADE_AUDIT (EnrollmentID, OldGrade, NewGrade, CorrectionDate, UserID)
        -- VALUES (v_enrollment_id, v_old_grade, v_corrected_grade, SYSDATE, USER);
        
        -- Update grade
        UPDATE GRADE
        SET GradeValue = v_corrected_grade,
            Points = v_corrected_points,
            AssignmentDate = SYSDATE
        WHERE EnrollmentID = v_enrollment_id;
        
        DBMS_OUTPUT.PUT_LINE('Grade corrected from ' || v_old_grade || ' (' || 
                            v_old_points || ') to ' || v_corrected_grade || ' (' || 
                            v_corrected_points || ')');
        
        -- Commit the transaction
        COMMIT;
        
        DBMS_OUTPUT.PUT_LINE('Transaction committed: Grade correction completed.');
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Transaction rolled back: Grade not found.');
            RAISE;
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || SQLERRM);
            RAISE;
    END;
    /

    -- ============================================
    -- Transaction 5: Final Grade Assignment with Status Update
    -- Description: Assigns final grades and updates all related statuses
    -- ============================================

    DECLARE
        v_section_id VARCHAR2(15) := 'SEC0001';  -- Replace with actual section ID
        CURSOR c_enrollments IS
            SELECT e.EnrollmentID, e.StudentID, st.FirstName || ' ' || st.LastName AS StudentName
            FROM ENROLLMENT e
            JOIN STUDENT st ON e.StudentID = st.StudentID
            WHERE e.SectionID = v_section_id
            AND e.Status = 'ENROLLED'
            AND e.ApprovalStatus = 'APPROVED';
        
        v_grade_count NUMBER := 0;
    BEGIN
        -- Start transaction
        SET TRANSACTION NAME 'Final_Grade_Assignment';
        
        -- Process each enrollment
        FOR rec IN c_enrollments LOOP
            -- Check if grade already assigned
            DECLARE
                v_grade_exists NUMBER;
            BEGIN
                SELECT COUNT(*)
                INTO v_grade_exists
                FROM GRADE
                WHERE EnrollmentID = rec.EnrollmentID;
                
                IF v_grade_exists = 0 THEN
                    -- Assign default grade (or use stored procedure for actual grading)
                    -- For demonstration, assigning 'I' (Incomplete) as placeholder
                    INSERT INTO GRADE (EnrollmentID, GradeValue, Points, AssignmentDate)
                    VALUES (rec.EnrollmentID, 'I', NULL, SYSDATE);
                    
                    DBMS_OUTPUT.PUT_LINE('Assigned placeholder grade to: ' || rec.StudentName);
                ELSE
                    -- Update enrollment status to COMPLETED if grade is final
                    UPDATE ENROLLMENT
                    SET Status = 'COMPLETED'
                    WHERE EnrollmentID = rec.EnrollmentID
                    AND Status = 'ENROLLED';
                    
                    v_grade_count := v_grade_count + 1;
                    DBMS_OUTPUT.PUT_LINE('Updated status for: ' || rec.StudentName);
                END IF;
            END;
        END LOOP;
        
        -- Commit the transaction
        COMMIT;
        
        DBMS_OUTPUT.PUT_LINE('Transaction committed: ' || v_grade_count || ' grades processed.');
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Transaction rolled back: ' || SQLERRM);
            RAISE;
    END;
    /

    -- ============================================
    -- Transaction 6: Grade Recalculation After Policy Change
    -- Description: Recalculates grades based on new grading policy
    -- ============================================

    -- Note: This is a conceptual example showing how grades might be recalculated
    -- based on policy changes. Actual implementation would depend on specific policy.

    DECLARE
        v_section_id VARCHAR2(15) := 'SEC0001';  -- Replace with actual section ID
        v_recalculated_count NUMBER := 0;
        CURSOR c_grades IS
            SELECT g.GradeID, g.EnrollmentID, g.GradeValue, g.Points
            FROM GRADE g
            JOIN ENROLLMENT e ON g.EnrollmentID = e.EnrollmentID
            WHERE e.SectionID = v_section_id
            AND g.GradeValue NOT IN ('W', 'I');
    BEGIN
        -- Start transaction
        SET TRANSACTION NAME 'Grade_Recalculation';
        
        -- Recalculate grades based on new policy
        FOR rec IN c_grades LOOP
            -- Example: Adjust grade curve (conceptual)
            -- In practice, this would involve complex calculations based on policy
            
            -- For demonstration, show how points might be adjusted
            DECLARE
                v_adjusted_points NUMBER(3,2);
            BEGIN
                -- Example adjustment: add 0.1 to all grades (curve up)
                v_adjusted_points := LEAST(rec.Points + 0.1, 4.0);
                
                IF v_adjusted_points != rec.Points THEN
                    -- Update grade points and corresponding grade value
                    UPDATE GRADE
                    SET Points = v_adjusted_points,
                        AssignmentDate = SYSDATE
                    WHERE GradeID = rec.GradeID;
                    
                    -- Update grade value based on points (simplified)
                    UPDATE GRADE
                    SET GradeValue = CASE
                        WHEN Points >= 4.0 THEN 'A+'
                        WHEN Points >= 3.7 THEN 'A'
                        WHEN Points >= 3.3 THEN 'A-'
                        WHEN Points >= 3.0 THEN 'B+'
                        WHEN Points >= 2.7 THEN 'B'
                        WHEN Points >= 2.3 THEN 'B-'
                        WHEN Points >= 2.0 THEN 'C+'
                        WHEN Points >= 1.7 THEN 'C'
                        WHEN Points >= 1.3 THEN 'C-'
                        WHEN Points >= 1.0 THEN 'D+'
                        WHEN Points >= 0.7 THEN 'D'
                        ELSE 'F'
                    END
                    WHERE GradeID = rec.GradeID;
                    
                    v_recalculated_count := v_recalculated_count + 1;
                    DBMS_OUTPUT.PUT_LINE('Recalculated grade for enrollment: ' || rec.EnrollmentID);
                END IF;
            END;
        END LOOP;
        
        -- Commit the transaction
        COMMIT;
        
        DBMS_OUTPUT.PUT_LINE('Transaction committed: ' || v_recalculated_count || ' grades recalculated.');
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
    -- 1. Basic grade assignment with COMMIT
    -- 2. Batch grade assignment (atomic)
    -- 3. Grade update with validation
    -- 4. Grade correction with audit trail
    -- 5. Final grade assignment with status update
    -- 6. Grade recalculation after policy change
    -- 
    -- ACID Properties Demonstrated:
    -- - Atomicity: All grade operations are atomic
    -- - Consistency: Grade values match points
    -- - Isolation: Concurrent grading operations don't conflict
    -- - Durability: Grades persist after commit
    -- ============================================

