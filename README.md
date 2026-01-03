# University Course Registration & Transcript System

## Project Overview

**Project Title:** University Course Registration & Transcript System  
**Course:** Database Systems  
**Group Members:**
- **Group Leader:** Syed Ismail Ahmed (23K-0610)
- Eman Iftikhar (23K-0518)
- Sara Iqbal (23K-0669)

## Project Description

The University Course Registration & Transcript System automates academic database processes including:
- Course registration with prerequisite enforcement
- Grade management
- Transcript generation
- GPA/CGPA calculation

This project demonstrates key database concepts:
- ER Design & Normalization (up to BCNF)
- Relational Model (schema, constraints, updates)
- SQL (queries, joins, aggregation, views)
- Relational Algebra
- Transactions (commit/rollback)
- Concurrency & Recovery
- NoSQL (MongoDB extension - optional)

## Project Structure

```
db project/
├── README.md
├── documentation/
│   ├── ERD.md
│   ├── Normalization.md
│   └── Project_Proposal.md
├── sql/
│   ├── 01_schema_creation.sql
│   ├── 02_insert_sample_data.sql
│   ├── 03_triggers.sql
│   ├── 04_stored_procedures.sql
│   ├── 05_views.sql
│   └── 06_indexes.sql
├── queries/
│   ├── student_queries.sql
│   ├── faculty_queries.sql
│   ├── admin_queries.sql
│   └── relational_algebra.sql
├── transactions/
│   ├── enrollment_transactions.sql
│   ├── grading_transactions.sql
│   ├── concurrency_demo.sql
│   └── recovery_demo.sql
└── nosql/
    └── mongodb_extension.md
```

## Features

### Student Functions
- Register/drop courses (with prerequisite enforcement)
- View available courses
- View grades and transcripts

### Faculty Functions
- Assign/update grades
- View student enrollments for their courses

### Admin Functions
- Manage courses, faculty, and prerequisites
- Approve/monitor enrollments
- System administration

### Core Database Functions
- Normalized schema design (BCNF)
- Triggers for prerequisites and grade validation
- GPA/CGPA calculation
- Transaction handling for registration & grading
- Views for transcript generation
- Concurrency & recovery demonstrations

## Installation & Setup

1. **Prerequisites:**
   - Oracle Database (11g or higher)
   - Oracle SQL Developer or SQL*Plus
   - Oracle SQL Developer Data Modeler (for ERD)

2. **Database Setup:**
   ```sql
   -- Run scripts in order:
   @sql/01_schema_creation.sql
   @sql/02_insert_sample_data.sql
   @sql/03_triggers.sql
   @sql/04_stored_procedures.sql
   @sql/05_views.sql
   @sql/06_indexes.sql
   ```

3. **Testing:**
   - Execute queries from `queries/` directory
   - Run transaction examples from `transactions/` directory

## Team Contributions

- **Syed Ismail Ahmed (23K-0610) - Group Leader:**
  - Schema creation & constraints
  - SQL queries for faculty functions
  - Transaction handling & concurrency demo

- **Eman Iftikhar (23K-0518):**
  - ERD + normalization
  - Triggers for prerequisites and enrollment rules
  - Views for transcript generation

- **Sara Iqbal (23K-0669):**
  - Admin functions (course/faculty management)
  - GPA/CGPA calculation via PL/SQL functions
  - Recovery demonstration & documentation

## Database Concepts Demonstrated

### 1. ER Design & Normalization
- Entity identification and relationships
- Functional dependencies analysis
- Normalization up to BCNF

### 2. Relational Model
- Schema creation with constraints
- Primary keys, foreign keys, check constraints
- Update operations

### 3. SQL
- Basic queries (SELECT, INSERT, UPDATE, DELETE)
- Advanced queries (joins, subqueries, aggregation)
- Views for transcript generation
- Schema modification (ALTER TABLE)

### 4. Relational Algebra
- Selection (σ)
- Projection (π)
- Join operations
- Division queries

### 5. Transactions
- ACID properties
- COMMIT and ROLLBACK
- Savepoints

### 6. Concurrency & Recovery
- Locking mechanisms
- Timestamp ordering
- Recovery techniques

### 7. NoSQL (Optional Extension)
- Document-based storage in MongoDB
- Comparison with relational model

## Challenges & Risks

1. **Complex Normalization:** Ensuring schema reaches BCNF without redundancy
2. **Transaction Deadlocks:** Managing concurrency without conflicts
3. **Constraint Handling:** Implementing prerequisite logic accurately
4. **Recovery Simulation:** Demonstrating crash recovery scenarios
5. **NoSQL Extension:** Mapping relational transcripts into MongoDB documents

## License

This project is created for academic purposes as part of the Database Systems course.

