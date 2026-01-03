# Installation Guide
## University Course Registration & Transcript System

## Prerequisites

### Required Software:
1. **Oracle Database**
   - Version: Oracle 11g or higher (12c, 18c, 19c, 21c)
   - Download from: https://www.oracle.com/database/technologies/oracle-database-software-downloads.html

2. **Oracle SQL Developer** (Recommended)
   - Version: Latest stable version
   - Download from: https://www.oracle.com/tools/downloads/sqldev-downloads.html
   - Alternative: SQL*Plus (command-line tool)

3. **Oracle SQL Developer Data Modeler** (Optional, for ERD)
   - Download from: https://www.oracle.com/database/technologies/appdev/sqldev-downloads.html

## Step-by-Step Installation

### Step 1: Install Oracle Database

1. Download Oracle Database from the official website
2. Run the installer and follow the installation wizard
3. Set up a database instance (e.g., `ORCL` or `XE`)
4. Note down the following information:
   - Host: `localhost` (or your server IP)
   - Port: `1521` (default)
   - Service Name/SID: (e.g., `ORCL` or `XE`)
   - Username: `SYSTEM` (or create a new user)
   - Password: (your password)

### Step 2: Create Database User (Optional but Recommended)

Connect to Oracle as SYSTEM user:

```sql
-- Create a new user for the project
CREATE USER university_user IDENTIFIED BY password123;

-- Grant necessary privileges
GRANT CONNECT, RESOURCE, CREATE VIEW, CREATE PROCEDURE, CREATE TRIGGER TO university_user;

-- Grant unlimited tablespace (if needed)
ALTER USER university_user QUOTA UNLIMITED ON USERS;

-- Connect as the new user
CONNECT university_user/password123;
```

### Step 3: Download Project Files

1. Clone or download the project repository
2. Extract files to a local directory (e.g., `C:\db project\`)

### Step 4: Run Database Scripts

Open Oracle SQL Developer and connect to your database.

#### 4.1 Create Schema

Execute the schema creation script:

```sql
@sql/01_schema_creation.sql
```

Or manually open and run:
- Navigate to `sql/01_schema_creation.sql`
- Open in SQL Developer
- Execute (F5 or Run Script button)
- Verify: Check that all 8 tables are created

**Expected Output:**
- 8 tables created successfully
- No errors should appear

#### 4.2 Insert Sample Data

Execute the data insertion script:

```sql
@sql/02_insert_sample_data.sql
```

**Expected Output:**
- 4 departments inserted
- 5 students inserted
- 5 faculty members inserted
- 7 courses inserted
- 5 prerequisites inserted
- 7 sections inserted
- 12 enrollments inserted
- 12 grades inserted

#### 4.3 Create Triggers

Execute the triggers script:

```sql
@sql/03_triggers.sql
```

**Expected Output:**
- 7 triggers created successfully

#### 4.4 Create Stored Procedures

Execute the stored procedures script:

```sql
@sql/04_stored_procedures.sql
```

**Expected Output:**
- 3 functions created (CALCULATE_SEMESTER_GPA, CALCULATE_CGPA, GET_TOTAL_CREDITS)
- 6 procedures created (REGISTER_COURSE, DROP_COURSE, ASSIGN_GRADE, etc.)

#### 4.5 Create Views

Execute the views script:

```sql
@sql/05_views.sql
```

**Expected Output:**
- 8 views created successfully

#### 4.6 Create Indexes

Execute the indexes script:

```sql
@sql/06_indexes.sql
```

**Expected Output:**
- 21 indexes created successfully

### Step 5: Verify Installation

Run verification queries:

```sql
-- Check tables
SELECT table_name FROM user_tables ORDER BY table_name;

-- Check data
SELECT COUNT(*) FROM DEPARTMENT;
SELECT COUNT(*) FROM STUDENT;
SELECT COUNT(*) FROM FACULTY;
SELECT COUNT(*) FROM COURSE;
SELECT COUNT(*) FROM SECTION;
SELECT COUNT(*) FROM ENROLLMENT;
SELECT COUNT(*) FROM GRADE;

-- Check triggers
SELECT trigger_name FROM user_triggers;

-- Check procedures
SELECT object_name FROM user_procedures;

-- Check views
SELECT view_name FROM user_views;
```

**Expected Results:**
- 8 tables should exist
- Data counts should match sample data
- 7 triggers should exist
- Multiple procedures/functions should exist
- 8 views should exist

### Step 6: Test Basic Functionality

#### Test 1: View Student Transcript

```sql
-- View transcript for a student
SELECT * FROM V_STUDENT_TRANSCRIPT 
WHERE StudentID = '23K-0610';
```

#### Test 2: Calculate GPA

```sql
-- Calculate semester GPA
SELECT CALCULATE_SEMESTER_GPA('23K-0610', 'FALL', 2024) AS SemesterGPA FROM DUAL;

-- Calculate CGPA
SELECT CALCULATE_CGPA('23K-0610') AS CGPA FROM DUAL;
```

#### Test 3: Test Transaction

```sql
-- Test enrollment transaction
BEGIN
    REGISTER_COURSE('23K-0610', 'SEC0006', 'PENDING');
    DBMS_OUTPUT.PUT_LINE('Registration successful');
END;
/
```

## Troubleshooting

### Common Issues:

#### Issue 1: "Table or view does not exist"
**Solution:**
- Ensure you're connected to the correct database user
- Run scripts in the correct order
- Check if previous scripts executed successfully

#### Issue 2: "ORA-00942: table or view does not exist"
**Solution:**
- Verify you're connected as the correct user
- Check if the schema creation script ran successfully
- Use `SELECT * FROM user_tables;` to verify tables exist

#### Issue 3: "ORA-00955: name is already used by an existing object"
**Solution:**
- Drop existing objects first:
  ```sql
  DROP TABLE TABLE_NAME CASCADE CONSTRAINTS;
  ```
- Or modify script to use `CREATE OR REPLACE` where applicable

#### Issue 4: "ORA-01031: insufficient privileges"
**Solution:**
- Connect as SYSTEM user and grant privileges:
  ```sql
  GRANT CREATE TABLE, CREATE VIEW, CREATE PROCEDURE, CREATE TRIGGER TO your_user;
  ```

#### Issue 5: "ORA-00922: missing or invalid option"
**Solution:**
- Check Oracle version compatibility
- Ensure SQL syntax is correct for your Oracle version
- Verify reserved words are not used as identifiers

### Verification Checklist

- [ ] Oracle Database installed and running
- [ ] Database user created with proper privileges
- [ ] All 8 tables created successfully
- [ ] Sample data inserted successfully
- [ ] All triggers created without errors
- [ ] All stored procedures created successfully
- [ ] All views created successfully
- [ ] Indexes created successfully
- [ ] Test queries return expected results

## Next Steps

After successful installation:

1. **Explore Queries:**
   - Run queries from `queries/student_queries.sql`
   - Run queries from `queries/faculty_queries.sql`
   - Run queries from `queries/admin_queries.sql`

2. **Test Transactions:**
   - Execute examples from `transactions/enrollment_transactions.sql`
   - Execute examples from `transactions/grading_transactions.sql`

3. **Demonstrate Concurrency:**
   - Run scripts from `transactions/concurrency_demo.sql`
   - Test with multiple sessions

4. **Explore Recovery:**
   - Run examples from `transactions/recovery_demo.sql`

5. **Study Relational Algebra:**
   - Review queries in `queries/relational_algebra.sql`
   - Compare SQL with relational algebra notation

6. **Optional: MongoDB Extension:**
   - Review `nosql/mongodb_extension.md`
   - Install MongoDB (optional)
   - Test ETL process (optional)

## Additional Resources

- Oracle Database Documentation: https://docs.oracle.com/en/database/
- Oracle SQL Developer User Guide: https://docs.oracle.com/en/database/oracle/sql-developer/
- SQL Tutorial: https://www.w3schools.com/sql/

## Support

For issues or questions:
1. Check the troubleshooting section above
2. Review Oracle error messages carefully
3. Consult Oracle documentation
4. Verify script execution order

## Notes

- All scripts are tested on Oracle 19c
- Sample data includes realistic university scenarios
- All constraints and triggers enforce business rules
- Views provide convenient access to complex data

