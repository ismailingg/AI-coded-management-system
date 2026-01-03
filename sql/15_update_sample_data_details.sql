-- ============================================
-- Update Sample Data with Proper details
-- This script refines the data inserted in 02 to have proper Semester, Program, etc.
-- ============================================

-- Update Students with specific programs and semesters
UPDATE STUDENT SET Program = 'CS', CurrentSemester = 1 WHERE StudentID = '23K-0610';
UPDATE STUDENT SET Program = 'CS', CurrentSemester = 1 WHERE StudentID = '23K-0518';
UPDATE STUDENT SET Program = 'CS', CurrentSemester = 2 WHERE StudentID = '23K-0669';
UPDATE STUDENT SET Program = 'CS', CurrentSemester = 3 WHERE StudentID = '23K-0321';
UPDATE STUDENT SET Program = 'MATH', CurrentSemester = 1 WHERE StudentID = '23K-0456';

COMMIT;

