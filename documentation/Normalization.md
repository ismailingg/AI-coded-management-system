# Database Normalization Analysis

## Normalization Process: Up to BCNF (Boyce-Codd Normal Form)

### Initial Relations (Pre-Normalized)

We start with identifying key entities and their attributes, then analyze functional dependencies.

### Functional Dependencies Analysis

#### 1. STUDENT Relation
**Attributes:** StudentID, FirstName, LastName, Email, DateOfBirth, PhoneNumber, AdmissionDate, DepartmentID, DepartmentName

**Functional Dependencies:**
- StudentID → FirstName, LastName, Email, DateOfBirth, PhoneNumber, AdmissionDate, DepartmentID
- DepartmentID → DepartmentName
- Email → StudentID

**Normalization:**
- **1NF:** Already atomic (no multi-valued attributes)
- **2NF:** Remove partial dependencies
  - Issue: DepartmentID → DepartmentName (partial dependency if DepartmentID is part of composite key)
  - Solution: DepartmentName should be in DEPARTMENT table, not STUDENT
- **3NF:** Remove transitive dependencies
  - Issue: StudentID → DepartmentID → DepartmentName (transitive)
  - Solution: Separate DEPARTMENT table
- **BCNF:** All determinants are candidate keys ✓
  - StudentID is primary key ✓
  - Email is candidate key (unique) ✓

**Final STUDENT Table:**
- StudentID (PK)
- FirstName, LastName, Email, DateOfBirth, PhoneNumber, AdmissionDate
- DepartmentID (FK → DEPARTMENT)

#### 2. DEPARTMENT Relation
**Attributes:** DepartmentID, DepartmentName, HeadOfDepartment, BuildingLocation

**Functional Dependencies:**
- DepartmentID → DepartmentName, HeadOfDepartment, BuildingLocation
- DepartmentName → DepartmentID

**Normalization:**
- **1NF:** ✓ Atomic values
- **2NF:** ✓ No partial dependencies (single attribute PK)
- **3NF:** ✓ No transitive dependencies
- **BCNF:** ✓ All determinants are candidate keys
  - DepartmentID is PK
  - DepartmentName is candidate key

**Final DEPARTMENT Table:**
- DepartmentID (PK)
- DepartmentName (UNIQUE)
- HeadOfDepartment
- BuildingLocation

#### 3. COURSE Relation
**Attributes:** CourseID, CourseName, CreditHours, DepartmentID, Description

**Functional Dependencies:**
- CourseID → CourseName, CreditHours, DepartmentID, Description

**Normalization:**
- **1NF:** ✓ Atomic values
- **2NF:** ✓ No partial dependencies
- **3NF:** ✓ No transitive dependencies
- **BCNF:** ✓ All determinants are candidate keys

**Final COURSE Table:**
- CourseID (PK)
- CourseName, CreditHours, Description
- DepartmentID (FK → DEPARTMENT)

#### 4. PREREQUISITE Relation
**Attributes:** CourseID, PrerequisiteID, MinGrade

**Functional Dependencies:**
- (CourseID, PrerequisiteID) → MinGrade

**Normalization:**
- **1NF:** ✓ Atomic values
- **2NF:** ✓ No partial dependencies (composite key, all attributes dependent on full key)
- **3NF:** ✓ No transitive dependencies
- **BCNF:** ✓ All determinants are candidate keys

**Final PREREQUISITE Table:**
- CourseID (PK, FK → COURSE)
- PrerequisiteID (PK, FK → COURSE)
- MinGrade

#### 5. FACULTY Relation
**Attributes:** FacultyID, FirstName, LastName, Email, PhoneNumber, DepartmentID, Designation

**Functional Dependencies:**
- FacultyID → FirstName, LastName, Email, PhoneNumber, DepartmentID, Designation
- Email → FacultyID

**Normalization:**
- **1NF:** ✓ Atomic values
- **2NF:** ✓ No partial dependencies
- **3NF:** ✓ No transitive dependencies
- **BCNF:** ✓ All determinants are candidate keys

**Final FACULTY Table:**
- FacultyID (PK)
- FirstName, LastName, Email, PhoneNumber, Designation
- DepartmentID (FK → DEPARTMENT)

#### 6. SECTION Relation
**Attributes:** SectionID, CourseID, FacultyID, Semester, Year, Capacity, EnrollmentCount

**Functional Dependencies:**
- SectionID → CourseID, FacultyID, Semester, Year, Capacity, EnrollmentCount

**Normalization:**
- **1NF:** ✓ Atomic values
- **2NF:** ✓ No partial dependencies
- **3NF:** ✓ No transitive dependencies
- **BCNF:** ✓ All determinants are candidate keys

**Final SECTION Table:**
- SectionID (PK)
- CourseID (FK → COURSE)
- FacultyID (FK → FACULTY)
- Semester, Year, Capacity, EnrollmentCount

#### 7. ENROLLMENT Relation
**Attributes:** EnrollmentID, StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus

**Functional Dependencies:**
- EnrollmentID → StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus

**Normalization:**
- **1NF:** ✓ Atomic values
- **2NF:** ✓ No partial dependencies
- **3NF:** ✓ No transitive dependencies
- **BCNF:** ✓ All determinants are candidate keys

**Final ENROLLMENT Table:**
- EnrollmentID (PK)
- StudentID (FK → STUDENT)
- SectionID (FK → SECTION)
- EnrollmentDate, Status, ApprovalStatus

#### 8. GRADE Relation
**Attributes:** GradeID, EnrollmentID, GradeValue, Points, AssignmentDate

**Functional Dependencies:**
- GradeID → EnrollmentID, GradeValue, Points, AssignmentDate
- EnrollmentID → GradeID (one-to-one relationship)

**Normalization:**
- **1NF:** ✓ Atomic values
- **2NF:** ✓ No partial dependencies
- **3NF:** ✓ No transitive dependencies
- **BCNF:** ✓ All determinants are candidate keys

**Final GRADE Table:**
- GradeID (PK)
- EnrollmentID (FK → ENROLLMENT, UNIQUE)
- GradeValue, Points, AssignmentDate

## Normalization Summary

All relations are normalized to **BCNF (Boyce-Codd Normal Form)**:

### Rules Satisfied:
1. ✓ **First Normal Form (1NF):** All attributes are atomic
2. ✓ **Second Normal Form (2NF):** No partial dependencies
3. ✓ **Third Normal Form (3NF):** No transitive dependencies
4. ✓ **BCNF:** Every determinant is a candidate key

### Key Design Decisions:

1. **Separated DEPARTMENT from STUDENT/COURSE/FACULTY** to eliminate redundancy and transitive dependencies.

2. **Used composite key for PREREQUISITE** (CourseID, PrerequisiteID) as both are required to uniquely identify a prerequisite relationship.

3. **Separated GRADE from ENROLLMENT** to maintain 1:1 relationship while allowing flexible grade assignment timing.

4. **Used SectionID as primary key for SECTION** rather than composite key (CourseID, Semester, Year) to allow multiple sections per course in same semester.

5. **EnrollmentID as surrogate key** for ENROLLMENT to avoid complexity of composite keys.

### Benefits of BCNF Design:

- **No redundancy:** Department information stored once
- **Data integrity:** Foreign key constraints enforce referential integrity
- **Update efficiency:** Changes to department info update one place
- **Insert efficiency:** No null values in foreign keys (if properly constrained)
- **Delete efficiency:** Cascade rules handle deletions appropriately

## Functional Dependency Diagram

```
STUDENT:
StudentID → {FirstName, LastName, Email, DateOfBirth, PhoneNumber, AdmissionDate, DepartmentID}
Email → StudentID

DEPARTMENT:
DepartmentID → {DepartmentName, HeadOfDepartment, BuildingLocation}
DepartmentName → DepartmentID

COURSE:
CourseID → {CourseName, CreditHours, DepartmentID, Description}

FACULTY:
FacultyID → {FirstName, LastName, Email, PhoneNumber, DepartmentID, Designation}
Email → FacultyID

SECTION:
SectionID → {CourseID, FacultyID, Semester, Year, Capacity, EnrollmentCount}

PREREQUISITE:
(CourseID, PrerequisiteID) → MinGrade

ENROLLMENT:
EnrollmentID → {StudentID, SectionID, EnrollmentDate, Status, ApprovalStatus}

GRADE:
GradeID → {EnrollmentID, GradeValue, Points, AssignmentDate}
EnrollmentID → GradeID
```

