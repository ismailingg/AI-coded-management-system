# NoSQL Extension: MongoDB Transcript Storage

## Overview

This document demonstrates how the University Course Registration & Transcript System can be extended to use MongoDB for storing and retrieving transcript data. This serves as a bonus/optional extension to demonstrate NoSQL database concepts.

## Why MongoDB for Transcripts?

### Advantages:
1. **Document-Based Storage**: Transcripts can be stored as complete documents with nested information
2. **Schema Flexibility**: Easy to add new fields without schema changes
3. **Performance**: Fast retrieval of entire transcript documents
4. **Denormalization**: Store related data together for faster reads

### Use Cases:
- Store complete student transcripts as documents
- Archive historical transcript data
- Generate reports quickly from document structure
- Support different transcript formats easily

## MongoDB Schema Design

### Collection: `students`

```javascript
{
  "_id": ObjectId("..."),
  "studentId": "23K-0610",
  "firstName": "Syed Ismail",
  "lastName": "Ahmed",
  "email": "syed.ahmed@university.edu",
  "departmentId": "DEPT0001",
  "departmentName": "Computer Science",
  "admissionDate": ISODate("2023-09-01"),
  "cgpa": 3.85,
  "totalCredits": 18
}
```

### Collection: `transcripts`

```javascript
{
  "_id": ObjectId("..."),
  "studentId": "23K-0610",
  "studentName": "Syed Ismail Ahmed",
  "generatedDate": ISODate("2024-12-20"),
  "academicHistory": [
    {
      "year": 2024,
      "semester": "FALL",
      "gpa": 3.92,
      "courses": [
        {
          "courseId": "CS1001",
          "courseName": "Introduction to Programming",
          "creditHours": 3,
          "sectionId": "SEC0001",
          "grade": "A",
          "points": 4.0,
          "facultyName": "Dr. Ahmed Khan"
        },
        {
          "courseId": "MATH1001",
          "courseName": "Calculus I",
          "creditHours": 3,
          "sectionId": "SEC0004",
          "grade": "B+",
          "points": 3.3,
          "facultyName": "Dr. Sarah Williams"
        }
      ]
    },
    {
      "year": 2023,
      "semester": "SPRING",
      "gpa": 3.75,
      "courses": [
        // ... courses for Spring 2023
      ]
    }
  ],
  "summary": {
    "totalCredits": 18,
    "cgpa": 3.85,
    "coursesCompleted": 6,
    "coursesInProgress": 2
  }
}
```

### Collection: `courses`

```javascript
{
  "_id": ObjectId("..."),
  "courseId": "CS2001",
  "courseName": "Data Structures",
  "creditHours": 3,
  "departmentId": "DEPT0001",
  "departmentName": "Computer Science",
  "description": "Arrays, linked lists, stacks, queues, trees, graphs",
  "prerequisites": [
    {
      "courseId": "CS1001",
      "courseName": "Introduction to Programming",
      "minGrade": "C"
    }
  ]
}
```

## MongoDB Operations

### 1. Insert Student Transcript

```javascript
// Insert a complete transcript document
db.transcripts.insertOne({
  "studentId": "23K-0610",
  "studentName": "Syed Ismail Ahmed",
  "generatedDate": new Date(),
  "academicHistory": [
    {
      "year": 2024,
      "semester": "FALL",
      "gpa": 3.92,
      "courses": [
        {
          "courseId": "CS1001",
          "courseName": "Introduction to Programming",
          "creditHours": 3,
          "grade": "A",
          "points": 4.0
        }
      ]
    }
  ],
  "summary": {
    "totalCredits": 3,
    "cgpa": 4.0,
    "coursesCompleted": 1
  }
});
```

### 2. Query Student Transcript

```javascript
// Get complete transcript for a student
db.transcripts.findOne(
  { "studentId": "23K-0610" },
  { sort: { "generatedDate": -1 } }
);

// Get transcript with specific semester
db.transcripts.aggregate([
  { $match: { "studentId": "23K-0610" } },
  { $unwind: "$academicHistory" },
  { $match: { "academicHistory.semester": "FALL", "academicHistory.year": 2024 } },
  { $project: { "academicHistory": 1 } }
]);
```

### 3. Update Transcript (Add New Semester)

```javascript
// Add new semester to existing transcript
db.transcripts.updateOne(
  { "studentId": "23K-0610" },
  {
    $push: {
      "academicHistory": {
        "year": 2025,
        "semester": "SPRING",
        "gpa": 3.88,
        "courses": [
          {
            "courseId": "CS2002",
            "courseName": "Database Systems",
            "creditHours": 3,
            "grade": "A-",
            "points": 3.7
          }
        ]
      }
    },
    $set: {
      "generatedDate": new Date(),
      "summary.cgpa": 3.90,
      "summary.totalCredits": 21,
      "summary.coursesCompleted": 7
    }
  }
);
```

### 4. Query Students by GPA

```javascript
// Find students with CGPA >= 3.5
db.transcripts.find(
  { "summary.cgpa": { $gte: 3.5 } },
  { "studentId": 1, "studentName": 1, "summary.cgpa": 1 }
).sort({ "summary.cgpa": -1 });
```

### 5. Aggregation: Average GPA by Department

```javascript
db.transcripts.aggregate([
  {
    $lookup: {
      "from": "students",
      "localField": "studentId",
      "foreignField": "studentId",
      "as": "studentInfo"
    }
  },
  { $unwind: "$studentInfo" },
  {
    $group: {
      "_id": "$studentInfo.departmentName",
      "averageCGPA": { $avg: "$summary.cgpa" },
      "studentCount": { $sum: 1 }
    }
  },
  { $sort: { "averageCGPA": -1 } }
]);
```

### 6. Find Students Taking Specific Course

```javascript
// Find all students who have taken CS1001
db.transcripts.find(
  {
    "academicHistory.courses.courseId": "CS1001"
  },
  {
    "studentId": 1,
    "studentName": 1,
    "academicHistory.courses": {
      $elemMatch: { "courseId": "CS1001" }
    }
  }
);
```

## Integration with Oracle Database

### Option 1: Data Replication
- Periodically export transcript data from Oracle to MongoDB
- Use MongoDB for read-heavy operations
- Keep Oracle as source of truth

### Option 2: Hybrid Approach
- Store current semester data in Oracle (transactional)
- Archive completed semesters to MongoDB (analytical)
- Query both databases as needed

### Option 3: ETL Process
- Extract transcript data from Oracle
- Transform to MongoDB document format
- Load into MongoDB collections

## Example: ETL Script (Python with MongoDB)

```python
import cx_Oracle
from pymongo import MongoClient
from datetime import datetime

# Connect to Oracle
oracle_conn = cx_Oracle.connect('username/password@hostname:port/sid')
oracle_cursor = oracle_conn.cursor()

# Connect to MongoDB
mongo_client = MongoClient('mongodb://localhost:27017/')
mongo_db = mongo_client['university_db']
transcripts_collection = mongo_db['transcripts']

# Query Oracle for transcript data
query = """
    SELECT 
        st.StudentID,
        st.FirstName || ' ' || st.LastName AS StudentName,
        sec.Semester,
        sec.Year,
        c.CourseID,
        c.CourseName,
        c.CreditHours,
        g.GradeValue,
        g.Points
    FROM ENROLLMENT e
    JOIN STUDENT st ON e.StudentID = st.StudentID
    JOIN SECTION sec ON e.SectionID = sec.SectionID
    JOIN COURSE c ON sec.CourseID = c.CourseID
    LEFT JOIN GRADE g ON e.EnrollmentID = g.EnrollmentID
    WHERE e.Status = 'COMPLETED'
    ORDER BY st.StudentID, sec.Year, sec.Semester, c.CourseID
"""

oracle_cursor.execute(query)
rows = oracle_cursor.fetchall()

# Transform and load into MongoDB
current_student = None
transcript_doc = None

for row in rows:
    student_id, student_name, semester, year, course_id, course_name, \
        credit_hours, grade, points = row
    
    # New student - create new document
    if current_student != student_id:
        if transcript_doc:
            # Save previous student's transcript
            transcripts_collection.insert_one(transcript_doc)
        
        # Create new transcript document
        current_student = student_id
        transcript_doc = {
            "studentId": student_id,
            "studentName": student_name,
            "generatedDate": datetime.now(),
            "academicHistory": [],
            "summary": {
                "totalCredits": 0,
                "cgpa": 0,
                "coursesCompleted": 0
            }
        }
    
    # Add course to appropriate semester
    semester_entry = None
    for hist in transcript_doc["academicHistory"]:
        if hist["semester"] == semester and hist["year"] == year:
            semester_entry = hist
            break
    
    if not semester_entry:
        semester_entry = {
            "semester": semester,
            "year": year,
            "courses": []
        }
        transcript_doc["academicHistory"].append(semester_entry)
    
    # Add course to semester
    course_entry = {
        "courseId": course_id,
        "courseName": course_name,
        "creditHours": credit_hours,
        "grade": grade or "In Progress",
        "points": points or 0
    }
    semester_entry["courses"].append(course_entry)
    
    # Update summary
    if grade and grade not in ["W", "I"]:
        transcript_doc["summary"]["totalCredits"] += credit_hours
        transcript_doc["summary"]["coursesCompleted"] += 1

# Save last student's transcript
if transcript_doc:
    transcripts_collection.insert_one(transcript_doc)

# Close connections
oracle_cursor.close()
oracle_conn.close()
mongo_client.close()

print("ETL process completed successfully!")
```

## Comparison: Relational vs. NoSQL

### Relational Model (Oracle)
**Advantages:**
- ACID compliance
- Complex queries with joins
- Data integrity through constraints
- Normalized structure (no redundancy)

**Disadvantages:**
- Requires joins for related data
- Schema changes can be complex
- Can be slower for document retrieval

### NoSQL Model (MongoDB)
**Advantages:**
- Fast document retrieval
- Flexible schema
- Natural document structure
- Good for read-heavy operations

**Disadvantages:**
- No built-in joins
- Data redundancy possible
- Limited transaction support
- Consistency trade-offs

## Best Practices

1. **Choose the Right Tool:**
   - Use Oracle for transactional operations (registration, grading)
   - Use MongoDB for analytical operations (transcript generation, reporting)

2. **Data Synchronization:**
   - Implement periodic sync jobs
   - Handle data consistency
   - Monitor data drift

3. **Indexing:**
   - Create indexes on frequently queried fields
   - Index studentId, courseId, year, semester

4. **Document Design:**
   - Store related data together
   - Balance between denormalization and size
   - Consider document size limits (16MB in MongoDB)

## Conclusion

The MongoDB extension demonstrates how NoSQL can complement relational databases:
- **Oracle**: Source of truth for transactional data
- **MongoDB**: Optimized storage for analytical/reporting data

This hybrid approach leverages the strengths of both database models while maintaining data integrity and performance.

