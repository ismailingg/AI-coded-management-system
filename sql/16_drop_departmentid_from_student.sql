-- ============================================
-- Drop DepartmentID from STUDENT table
-- ============================================

-- Drop the foreign key constraint first
ALTER TABLE STUDENT DROP CONSTRAINT FK_STUDENT_DEPT;

-- Drop the DepartmentID column
ALTER TABLE STUDENT DROP COLUMN DepartmentID;

COMMIT;

-- Verify the change
SELECT COLUMN_NAME, DATA_TYPE, NULLABLE 
FROM USER_TAB_COLUMNS 
WHERE TABLE_NAME = 'STUDENT'
ORDER BY COLUMN_ID;

