# Project Proposal: University Course Registration & Transcript System

## 1. Project Overview

**Project Title:** University Course Registration & Transcript System  
**Course:** Database Systems

## 2. Group Members

- **Group Leader:** Syed Ismail Ahmed (23K-0610)
- Eman Iftikhar (23K-0518)
- Sara Iqbal (23K-0669)

## 3. Project Description

The University Course Registration & Transcript System is designed to automate academic database processes such as course registration, prerequisite enforcement, grade management, transcript generation, and GPA/CGPA calculation.

It directly maps to the database concepts covered in the course:
- **ER Design & Normalization:** Entity identification, functional dependencies, and normalization up to BCNF.
- **Relational Model:** Schema creation, constraints, and update operations.
- **SQL:** Queries (basic to complex), joins, aggregation, views, schema changes.
- **Relational Algebra:** Implementation of selection, projection, join, and division queries.
- **Transactions:** Handling enrollment and grade updates with commit/rollback.
- **Concurrency & Recovery:** Applying locking/timestamp concepts and recovery techniques in transactions.
- **NoSQL (Bonus):** Exploring how transcripts could also be stored in a document-based NoSQL system like MongoDB.

### Objectives

- To design a normalized relational database for a university system.
- To enforce academic rules using constraints, triggers, and stored procedures.
- To implement SQL operations including retrieval, updates, and views.
- To demonstrate transaction management, concurrency, and recovery concepts.
- To explore integration with NoSQL as an extension.

### Scope of the Project

**Concepts Covered:**
- Database design (ERD, schema, normalization).
- SQL queries: basic, advanced, joins, aggregation, subqueries.
- Relational algebra queries.
- Views for transcript generation.
- Transactions with rollback/commit.
- Concurrency control & recovery.
- Introduction of NoSQL as an additional extension.

**Expected Outcomes:**
- Fully functional academic database schema in Oracle.
- Queries for each role (student, faculty, admin).
- Transcript generation view.
- Demonstration of ACID properties in transactions.
- Coverage of advanced SQL & recovery features.

### Functional Features

1. **Student Functions:**
   - Register/drop courses (with prerequisite enforcement).
   - View courses, grades, and transcripts.

2. **Faculty Functions:**
   - Assign/update grades.
   - View student enrollments.

3. **Admin Functions:**
   - Manage courses, faculty, and prerequisites.
   - Approve/monitor enrollments.

4. **Core Database Functions:**
   - Normalized schema design.
   - Triggers for prerequisites and grade validation.
   - GPA/CGPA calculation.
   - Transaction handling for registration & grading.
   - Views for transcripts.
   - Concurrency & recovery demonstrations.

## 4. Methodology

The project will be implemented in phases to align with course topics:

### 1. Design Phase
- Identify entities (Students, Courses, Enrollments, Grades, Faculty, Departments, Prerequisites).
- Normalize relations up to BCNF.
- Draw ERD and map into relational schemas.

### 2. Implementation Phase
- Implement tables & constraints in Oracle.
- Create SQL queries, relational algebra equivalents, and views.
- Develop triggers and stored procedures for business rules.
- Implement transaction handling (commit, rollback).
- Demonstrate concurrency (locking, timestamp ordering).
- Add recovery demonstration (simulated update failure handling).

### 3. Extension Phase (Optional)
- Store transcripts in MongoDB to demonstrate NoSQL concepts.

## 5. Tools and Technologies

- **Database:** Oracle DB (SQL & PL/SQL)
- **Design:** Oracle SQL Developer Data Modeler / draw.io
- **Optional Extension:** MongoDB (for NoSQL storage demo)
- **Version Control:** GitHub (for schema, queries, documentation)

## 6. Team Contributions

- **Syed Ismail Ahmed (23K-0610) – Group Leader:**
  - Schema creation & constraints.
  - SQL queries for faculty functions (grade management).
  - Transaction handling & concurrency demo.

- **Eman Iftikhar (23K-0518):**
  - ERD + normalization.
  - Triggers for prerequisites and enrollment rules.
  - Views for transcript generation.

- **Sara Iqbal (23K-0669):**
  - Admin functions (course/faculty management).
  - GPA/CGPA calculation via PL/SQL functions.
  - Recovery demonstration & documentation.

## 7. Challenges and Risks

- **Complex Normalization:** Ensuring schema reaches BCNF without redundancy.
- **Transaction Deadlocks:** Managing concurrency without conflicts.
- **Constraint Handling:** Implementing prerequisite logic accurately.
- **Recovery Simulation:** Demonstrating crash recovery.
- **NoSQL Extension:** Mapping relational transcripts into MongoDB.

