# Entity Relationship Diagram (ERD)

## Entities

### 1. STUDENT
- **Attributes:**
  - StudentID (PK): VARCHAR(10)
  - FirstName: VARCHAR(50)
  - LastName: VARCHAR(50)
  - Email: VARCHAR(100) UNIQUE
  - DateOfBirth: DATE
  - PhoneNumber: VARCHAR(15)
  - AdmissionDate: DATE
  - DepartmentID (FK): VARCHAR(10)

### 2. DEPARTMENT
- **Attributes:**
  - DepartmentID (PK): VARCHAR(10)
  - DepartmentName: VARCHAR(100) UNIQUE
  - HeadOfDepartment: VARCHAR(100)
  - BuildingLocation: VARCHAR(50)

### 3. COURSE
- **Attributes:**
  - CourseID (PK): VARCHAR(10)
  - CourseName: VARCHAR(100)
  - CreditHours: NUMBER(2)
  - DepartmentID (FK): VARCHAR(10)
  - Description: VARCHAR(500)

### 4. PREREQUISITE
- **Attributes:**
  - CourseID (PK, FK): VARCHAR(10)
  - PrerequisiteID (PK, FK): VARCHAR(10)
  - MinGrade: VARCHAR(2) [Required minimum grade]

### 5. FACULTY
- **Attributes:**
  - FacultyID (PK): VARCHAR(10)
  - FirstName: VARCHAR(50)
  - LastName: VARCHAR(50)
  - Email: VARCHAR(100) UNIQUE
  - PhoneNumber: VARCHAR(15)
  - DepartmentID (FK): VARCHAR(10)
  - Designation: VARCHAR(50)

### 6. SECTION
- **Attributes:**
  - SectionID (PK): VARCHAR(15)
  - CourseID (FK): VARCHAR(10)
  - FacultyID (FK): VARCHAR(10)
  - Semester: VARCHAR(10) [e.g., 'FALL2024', 'SPRING2024']
  - Year: NUMBER(4)
  - Capacity: NUMBER(3)
  - EnrollmentCount: NUMBER(3) DEFAULT 0

### 7. ENROLLMENT
- **Attributes:**
  - EnrollmentID (PK): NUMBER
  - StudentID (FK): VARCHAR(10)
  - SectionID (FK): VARCHAR(15)
  - EnrollmentDate: DATE
  - Status: VARCHAR(20) [e.g., 'ENROLLED', 'DROPPED', 'PENDING']
  - ApprovalStatus: VARCHAR(20) [e.g., 'APPROVED', 'PENDING', 'REJECTED']

### 8. GRADE
- **Attributes:**
  - GradeID (PK): NUMBER
  - EnrollmentID (FK): NUMBER UNIQUE
  - GradeValue: VARCHAR(2) [e.g., 'A', 'B+', 'C']
  - Points: NUMBER(3,2) [e.g., 4.0, 3.5]
  - AssignmentDate: DATE

### 9. TRANSCRIPT (View)
- **Attributes:**
  - StudentID
  - CourseID
  - CourseName
  - CreditHours
  - GradeValue
  - Points
  - Semester
  - Year
  - GPA
  - CGPA

## Relationships

1. **DEPARTMENT - STUDENT (1:N)**
   - One department has many students
   - Relationship: BelongsTo

2. **DEPARTMENT - COURSE (1:N)**
   - One department offers many courses
   - Relationship: Offers

3. **DEPARTMENT - FACULTY (1:N)**
   - One department has many faculty members
   - Relationship: BelongsTo

4. **COURSE - PREREQUISITE (N:M)**
   - One course can have many prerequisites
   - One course can be a prerequisite for many courses
   - Relationship: Requires

5. **COURSE - SECTION (1:N)**
   - One course can have many sections
   - Relationship: Has

6. **FACULTY - SECTION (1:N)**
   - One faculty member can teach many sections
   - Relationship: Teaches

7. **STUDENT - ENROLLMENT (1:N)**
   - One student can have many enrollments
   - Relationship: EnrollsIn

8. **SECTION - ENROLLMENT (1:N)**
   - One section can have many enrollments
   - Relationship: Contains

9. **ENROLLMENT - GRADE (1:1)**
   - One enrollment has one grade
   - Relationship: Has

## ERD Diagram Notation

```
[STUDENT]----<|ENROLLMENT|>----[SECTION]
    |                              |
    |                              |
    |                              |
    |                              |
    |                              |
    |                              |
    |                              |
[COURSE]----<|PREREQUISITE|>----[COURSE]
    |                              |
    |                              |
    |                              |
[FACULTY]----<|SECTION|>----[COURSE]
    |                              |
    |                              |
    |                              |
[DEPARTMENT]----<|COURSE|>----[COURSE]
    |                              |
    |                              |
    |                              |
[ENROLLMENT]----<|GRADE|>----[GRADE]
```

## Cardinality Summary

- DEPARTMENT : STUDENT = 1 : N
- DEPARTMENT : COURSE = 1 : N
- DEPARTMENT : FACULTY = 1 : N
- COURSE : SECTION = 1 : N
- FACULTY : SECTION = 1 : N
- STUDENT : ENROLLMENT = 1 : N
- SECTION : ENROLLMENT = 1 : N
- COURSE : PREREQUISITE = M : N (self-referential)
- ENROLLMENT : GRADE = 1 : 1

