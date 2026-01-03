# AI-Coded Management System

> A comprehensive University Course Registration & Transcript Management System built with a **database-first architecture** approach, demonstrating enterprise-level database design and implementation using Oracle Database.

[![Database](https://img.shields.io/badge/Database-Oracle-orange)](https://www.oracle.com/database/)
[![Backend](https://img.shields.io/badge/Backend-Node.js-green)](https://nodejs.org/)
[![Frontend](https://img.shields.io/badge/Frontend-HTML/CSS/JS-blue)](https://developer.mozilla.org/)
[![License](https://img.shields.io/badge/License-Academic-blue)](LICENSE)

## 🎯 Project Overview

This project is an **AI-coded management system** that implements a complete university course registration and transcript management platform. The system follows a **database-first design philosophy**, where the database schema, constraints, business logic, and data integrity rules are designed and implemented first, serving as the foundation for the entire application.

### Core Philosophy: Database-First Architecture

Unlike traditional application-first approaches, this system prioritizes:
- **Database schema design** as the primary architectural component
- **Business logic in the database** (triggers, stored procedures, functions)
- **Data integrity** enforced at the database level
- **Performance optimization** through proper indexing and query design
- **Transaction management** ensuring ACID compliance

## 🏗️ Architecture

### System Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                      Client Layer                            │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │
│  │   Student    │  │   Faculty    │  │    Admin     │     │
│  │   Portal     │  │   Portal     │  │   Portal     │     │
│  └──────────────┘  └──────────────┘  └──────────────┘     │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────┐
│                   Application Layer                         │
│  ┌──────────────────────────────────────────────────────┐  │
│  │         Express.js REST API Server                    │  │
│  │  ┌──────────┐  ┌──────────┐  ┌──────────┐          │  │
│  │  │ Student  │  │ Faculty  │  │  Admin   │          │  │
│  │  │  Routes  │  │  Routes  │  │  Routes  │          │  │
│  │  └──────────┘  └──────────┘  └──────────┘          │  │
│  │  ┌──────────────────────────────────────────────┐   │  │
│  │  │         Authentication Routes                │   │  │
│  │  └──────────────────────────────────────────────┘   │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────┐
│                    Database Layer                            │
│  ┌────────────────────────────────────────────────────┐ │
│  │              Oracle Database 19c+                      │ │
│  │  ┌──────────────────────────────────────────────────┐ │ │
│  │  │  Tables (8) - Normalized to BCNF                │ │ │
│  │  │  • DEPARTMENT, STUDENT, FACULTY, COURSE         │ │ │
│  │  │  • PREREQUISITE, SECTION, ENROLLMENT, GRADE     │ │ │
│  │  └──────────────────────────────────────────────────┘ │ │
│  │  ┌──────────────────────────────────────────────────┐ │ │
│  │  │  Business Logic Layer                            │ │ │
│  │  │  • 7 Triggers (Business Rules)                   │ │ │
│  │  │  • 9 Stored Procedures/Functions                 │ │ │
│  │  │  • 8 Views (Data Access Layer)                   │ │ │
│  │  │  • 21 Indexes (Performance Optimization)        │ │ │
│  │  └──────────────────────────────────────────────────┘ │ │
│  │  ┌──────────────────────────────────────────────────┐ │ │
│  │  │  Transaction Management                         │ │ │
│  │  │  • ACID Compliance                               │ │ │
│  │  │  • Concurrency Control                           │ │ │
│  │  │  • Recovery Mechanisms                           │ │ │
│  │  └──────────────────────────────────────────────────┘ │ │
│  └────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
```

### Database-First Design Flow

```
1. ER Design & Normalization
   └─> Entity Identification
   └─> Relationship Mapping
   └─> Normalization to BCNF
   
2. Schema Creation
   └─> Table Definitions
   └─> Constraints (PK, FK, CHECK, UNIQUE)
   └─> Data Types & Validation
   
3. Business Logic Implementation
   └─> Triggers (Data Integrity)
   └─> Stored Procedures (Business Operations)
   └─> Functions (Calculations)
   
4. Data Access Layer
   └─> Views (Complex Queries)
   └─> Indexes (Performance)
   
5. Application Layer
   └─> REST API (Express.js)
   └─> Frontend (HTML/CSS/JS)
```

## 🛠️ Tech Stack

### Backend
- **Runtime:** Node.js
- **Framework:** Express.js
- **Database Driver:** node-oracledb (Oracle Database Driver)
- **Authentication:** bcrypt (Password Hashing)
- **Middleware:** 
  - CORS (Cross-Origin Resource Sharing)
  - Morgan (HTTP Request Logging)
  - dotenv (Environment Configuration)

### Database
- **RDBMS:** Oracle Database 19c+ (11g+ compatible)
- **Language:** PL/SQL
- **Features Used:**
  - Triggers (Before/After, Row/Statement Level)
  - Stored Procedures & Functions
  - Views (Materialized & Regular)
  - Indexes (B-Tree, Composite, Function-Based)
  - Transactions (ACID Properties)
  - Concurrency Control (Locking Mechanisms)
  - Recovery (Rollback, Savepoints)

### Frontend
- **HTML5** - Structure
- **CSS3** - Styling
- **Vanilla JavaScript** - Client-side Logic
- **Fetch API** - REST API Communication

### Development Tools
- **Package Manager:** npm
- **Database Client:** Oracle SQL Developer / SQL*Plus
- **Version Control:** Git

## 🗄️ Database Design

### Database Schema

The system implements a normalized relational database schema with **8 core tables**:

| Table | Description | Key Features |
|-------|-------------|--------------|
| **DEPARTMENT** | Academic departments | Department hierarchy |
| **STUDENT** | Student records | Academic standing tracking |
| **FACULTY** | Faculty members | Department assignments |
| **COURSE** | Course catalog | Credit hours, prerequisites |
| **PREREQUISITE** | Course prerequisites | Enforced relationships |
| **SECTION** | Course sections | Semester, capacity, enrollment |
| **ENROLLMENT** | Student enrollments | Status, approval workflow |
| **GRADE** | Student grades | Points, grade values |

### Normalization

The database schema is normalized to **Boyce-Codd Normal Form (BCNF)**:
- Eliminates redundancy
- Ensures data integrity
- Optimizes storage
- Prevents update anomalies

### Database Objects

#### Triggers (7)
- **Prerequisite Validation** - Enforces course prerequisites
- **Capacity Management** - Validates section enrollment limits
- **Enrollment Count** - Auto-updates section enrollment counts
- **Grade Validation** - Ensures grade assignment rules
- **Duplicate Prevention** - Prevents duplicate enrollments
- **Status Management** - Auto-updates enrollment status

#### Stored Procedures & Functions (9)
- `CALCULATE_SEMESTER_GPA()` - Calculates semester GPA
- `CALCULATE_CGPA()` - Calculates cumulative GPA
- `GET_TOTAL_CREDITS()` - Returns total completed credits
- `REGISTER_COURSE()` - Handles course registration
- `DROP_COURSE()` - Handles course drops
- `ASSIGN_GRADE()` - Assigns/updates grades
- `APPROVE_ENROLLMENT()` - Approves pending enrollments
- `REJECT_ENROLLMENT()` - Rejects pending enrollments
- `DISPLAY_STUDENT_TRANSCRIPT()` - Formats transcript output

#### Views (8)
- `V_STUDENT_TRANSCRIPT` - Comprehensive transcript view
- `V_STUDENT_COURSE_HISTORY` - Course history summary
- `V_CURRENT_ENROLLMENTS` - Current semester enrollments
- `V_STUDENT_GPA_SUMMARY` - GPA and credit summary
- `V_COURSE_PREREQUISITES` - Prerequisite mappings
- `V_FACULTY_COURSE_ASSIGNMENTS` - Faculty assignments
- `V_ENROLLMENT_STATISTICS` - Enrollment analytics
- `V_STUDENT_PREREQUISITE_STATUS` - Prerequisite completion status

#### Indexes (21)
- Foreign key indexes for join optimization
- Composite indexes for multi-column queries
- Function-based indexes for calculated fields
- Search column indexes for frequently queried fields

## ✨ Features

### Student Portal
- ✅ Course registration with prerequisite validation
- ✅ Course drop functionality
- ✅ View available courses and sections
- ✅ View grades and transcripts
- ✅ GPA/CGPA calculation
- ✅ Enrollment status tracking

### Faculty Portal
- ✅ Assign grades to students
- ✅ Update existing grades
- ✅ View student enrollments
- ✅ View grade distributions
- ✅ Track ungraded students

### Admin Portal
- ✅ Manage courses, faculty, and students
- ✅ Manage course prerequisites
- ✅ Approve/reject enrollments
- ✅ View system statistics
- ✅ Generate reports

### Database Features
- ✅ **ACID Transactions** - Ensures data consistency
- ✅ **Concurrency Control** - Prevents data conflicts
- ✅ **Recovery Mechanisms** - Crash recovery support
- ✅ **Data Integrity** - Enforced at database level
- ✅ **Performance Optimization** - Strategic indexing
- ✅ **Business Logic** - Database-level enforcement

## 📦 Installation

### Prerequisites

1. **Oracle Database** (11g or higher)
   - Download from [Oracle Database Downloads](https://www.oracle.com/database/technologies/oracle-database-software-downloads.html)
   - Oracle Express Edition (XE) is sufficient for development

2. **Oracle Instant Client** (for node-oracledb)
   - Download from [Oracle Instant Client Downloads](https://www.oracle.com/database/technologies/instant-client/downloads.html)
   - Configure path in `config/db.js`

3. **Node.js** (v14 or higher)
   - Download from [Node.js Official Website](https://nodejs.org/)

### Setup Steps

1. **Clone the Repository**
   ```bash
   git clone https://github.com/yourusername/ai-coded-management-system.git
   cd ai-coded-management-system
   ```

2. **Install Dependencies**
   ```bash
   npm install
   ```

3. **Database Setup**
   
   Connect to Oracle Database and run scripts in order:
   ```sql
   @sql/01_schema_creation.sql
   @sql/02_insert_sample_data.sql
   @sql/03_triggers.sql
   @sql/04_stored_procedures.sql
   @sql/05_views.sql
   @sql/06_indexes.sql
   ```

4. **Environment Configuration**
   
   Create a `.env` file in the root directory:
   ```env
   DB_USER=your_username
   DB_PASSWORD=your_password
   DB_CONNECTION_STRING=localhost:1521/xe
   PORT=3000
   ```

5. **Update Oracle Client Path** (if needed)
   
   Edit `config/db.js` and update the Oracle Instant Client path:
   ```javascript
   oracledb.initOracleClient({ libDir: 'path/to/instantclient' });
   ```

6. **Start the Server**
   ```bash
   npm start
   ```
   
   Or for development with auto-reload:
   ```bash
   npm run dev
   ```

7. **Access the Application**
   
   Open your browser and navigate to:
   ```
   http://localhost:3000
   ```

## 📁 Project Structure

```
ai-coded-management-system/
├── config/
│   └── db.js                 # Database configuration & connection pool
├── documentation/
│   ├── ERD.md                # Entity Relationship Diagram
│   ├── Normalization.md      # Normalization analysis
│   └── Project_Proposal.md   # Original project proposal
├── public/
│   ├── css/
│   │   └── styles.css        # Frontend styles
│   ├── js/
│   │   ├── common.js         # Shared JavaScript functions
│   │   ├── student.js        # Student portal logic
│   │   ├── faculty.js        # Faculty portal logic
│   │   └── admin.js          # Admin portal logic
│   ├── index.html            # Landing page
│   ├── login.html            # Login page
│   ├── student.html          # Student portal
│   ├── faculty.html          # Faculty portal
│   └── admin.html            # Admin portal
├── queries/
│   ├── student_queries.sql   # Student-related queries
│   ├── faculty_queries.sql   # Faculty-related queries
│   ├── admin_queries.sql     # Admin-related queries
│   └── relational_algebra.sql # Relational algebra examples
├── routes/
│   ├── auth.js               # Authentication routes
│   ├── student.js            # Student API routes
│   ├── faculty.js            # Faculty API routes
│   └── admin.js              # Admin API routes
├── sql/
│   ├── 01_schema_creation.sql      # Database schema
│   ├── 02_insert_sample_data.sql  # Sample data
│   ├── 03_triggers.sql             # Database triggers
│   ├── 04_stored_procedures.sql    # Stored procedures & functions
│   ├── 05_views.sql                # Database views
│   ├── 06_indexes.sql              # Performance indexes
│   └── 07-18_*.sql                 # Additional schema updates
├── transactions/
│   ├── enrollment_transactions.sql # Enrollment transaction examples
│   ├── grading_transactions.sql    # Grading transaction examples
│   ├── concurrency_demo.sql        # Concurrency control demos
│   └── recovery_demo.sql           # Recovery technique demos
├── nosql/
│   └── mongodb_extension.md        # NoSQL extension documentation
├── .env.example                    # Environment variables template
├── .gitignore                      # Git ignore rules
├── package.json                     # Node.js dependencies
├── server.js                       # Express.js server
└── README.md                       # This file
```

## 🎓 Database Concepts Demonstrated

This project serves as a comprehensive demonstration of database systems concepts:

### 1. **ER Design & Normalization**
- Entity identification and relationship mapping
- Functional dependency analysis
- Normalization to BCNF (Boyce-Codd Normal Form)
- ERD documentation

### 2. **Relational Model**
- Schema design with constraints
- Primary keys, foreign keys, check constraints
- Data integrity enforcement
- Update operations

### 3. **SQL & PL/SQL**
- Basic to advanced SQL queries
- Joins (INNER, LEFT, RIGHT, FULL OUTER)
- Subqueries and correlated subqueries
- Aggregation and grouping
- Views and materialized views
- Stored procedures and functions
- Triggers (BEFORE/AFTER, ROW/STATEMENT level)

### 4. **Relational Algebra**
- Selection (σ)
- Projection (π)
- Join operations (⨝)
- Union, Intersection, Difference
- Division operations

### 5. **Transactions**
- ACID properties (Atomicity, Consistency, Isolation, Durability)
- COMMIT and ROLLBACK
- Savepoints
- Transaction isolation levels

### 6. **Concurrency Control**
- Locking mechanisms (shared, exclusive)
- Deadlock detection and prevention
- Lost update prevention
- Phantom read prevention
- Serializable isolation

### 7. **Recovery**
- Transaction rollback
- Savepoint and partial rollback
- Crash recovery simulation
- Point-in-time recovery
- Undo/redo log concepts

### 8. **Performance Optimization**
- Strategic indexing
- Query optimization
- Function-based indexes
- Composite indexes

## 🔐 Security Features

- Password hashing using bcrypt
- Environment variable configuration (.env)
- SQL injection prevention through parameterized queries
- Role-based access control (Student, Faculty, Admin)
- Database-level constraint enforcement

## 🚀 Usage Examples

### Student Registration
```sql
-- Register for a course
BEGIN
    REGISTER_COURSE('STUDENT_ID', 'SECTION_ID', 'PENDING');
END;
/
```

### Grade Assignment
```sql
-- Assign grade to student
BEGIN
    ASSIGN_GRADE('ENROLLMENT_ID', 'A', 4.0);
END;
/
```

### GPA Calculation
```sql
-- Calculate semester GPA
SELECT CALCULATE_SEMESTER_GPA('STUDENT_ID', 'FALL', 2024) AS GPA FROM DUAL;

-- Calculate CGPA
SELECT CALCULATE_CGPA('STUDENT_ID') AS CGPA FROM DUAL;
```

## 📊 Database Statistics

- **Tables:** 8
- **Triggers:** 7
- **Stored Procedures/Functions:** 9
- **Views:** 8
- **Indexes:** 21
- **Constraints:** 30+
- **Lines of SQL/PL-SQL:** 5000+

## 🤝 Contributing

This is an AI-coded project demonstrating database-first architecture. Contributions, suggestions, and improvements are welcome!

## 📝 License

This project is created for academic and educational purposes.

## 🙏 Acknowledgments

- Oracle Database for providing robust RDBMS capabilities
- Node.js community for excellent tooling and libraries
- Database systems course curriculum for comprehensive coverage

---

**Built with ❤️ using Database-First Architecture**

*This project demonstrates enterprise-level database design principles and serves as a comprehensive reference for database systems implementation.*
