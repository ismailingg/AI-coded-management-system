# University Portal Installation & Run Guide

## 1. Prerequisites
- **Node.js**: Install from [nodejs.org](https://nodejs.org/) (v14+ recommended).
- **Oracle Database**: Ensure your Oracle database is running and accessible.
- **Oracle Instant Client**: (Optional) Required if you don't have a local database installation but are connecting remotely, or on some OS configurations for `node-oracledb`.

## 2. Database Setup
Before running the application, ensure you have executed the SQL scripts provided in the `sql/` directory of this project.
1. Connect to your Oracle database using a tool like SQL Developer or SQLPlus.
2. Run the scripts in order:
   - `sql/01_schema_creation.sql`
   - `sql/02_insert_sample_data.sql` (Optional, for test data)
   - `sql/03_triggers.sql`
   - `sql/04_stored_procedures.sql`
   - `sql/05_views.sql`

## 3. Application Setup

### Step 1: Install Dependencies
Open a terminal in the project root (`university-portal`) and run:
```bash
npm install
```

### Step 2: Configure Environment
1. Open the `.env` file in the project root.
2. Update the placeholders with your actual Oracle Database credentials:
   ```env
   DB_USER=YOUR_USERNAME      # e.g., university_user or system
   DB_PASSWORD=YOUR_PASSWORD  # e.g., password123
   DB_CONNECTION_STRING=localhost:1521/xe  # e.g., localhost:1521/orcl or localhost:1521/xepdb1
   PORT=3000
   ```

### Step 3: Run the Server
Start the application server:
```bash
npm start
```
or for development (auto-restart on changes):
```bash
npm run dev
```

## 4. Usage
Open your web browser and navigate to:
[http://localhost:3000](http://localhost:3000)

### Portals
- **Student Portal**: 
  - Log in with a Student ID (e.g., `23K-0610`, `23K-0611`, `23K-0612`).
  - View courses, register, and check transcripts.
  
- **Faculty Portal**:
  - Log in with a Faculty ID (e.g., `FAC0001`, `FAC0002`).
  - View student enrollments and assign grades.

- **Admin Portal**:
  - No login required for this demo (direct access).
  - View and approve/reject pending enrollments.

## 5. Troubleshooting
- **ORA-12541: TNS:no listener**: Check if your Oracle Database service is running.
- **ORA-01017: invalid username/password**: Check your `.env` credentials.
- **NJS-045**: Check if your `connectString` is correct and accessible.

