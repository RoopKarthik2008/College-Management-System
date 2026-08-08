# College Management System

## 1. Project Overview

The **College Management System** is a database management system designed to manage and organize important college information such as students, departments, courses, subjects, staff, attendance, examinations, marks, library transactions, and fee details.

The system uses a relational database to maintain data efficiently and establish relationships between different entities.

## 2. Objectives

- Manage student information.
- Manage departments and courses.
- Manage staff and subjects.
- Record student enrollment.
- Track student attendance.
- Manage examinations and marks.
- Manage library books and book issues.
- Maintain student fee information.
- Retrieve useful information using SQL queries.
- Maintain data integrity using primary keys and foreign keys.
- Automate operations using stored procedures and triggers.

## 3. Technologies Used

- **Database:** MySQL
- **Database Tool:** MySQL Workbench
- **ER Diagram:** Draw.io
- **Query Language:** SQL

## 4. Database Tables

The system contains the following 12 tables:

1. Department
2. Course
3. Student
4. Staff
5. Subject
6. Enrollment
7. Attendance
8. Exam
9. Marks
10. Library
11. Book_Issue
12. Fee

## 5. Database Design

The database was designed using an **ER diagram** and normalized to reduce data redundancy and maintain data consistency.

The database uses:

- Primary Keys
- Foreign Keys
- Relationships between tables
- NOT NULL constraints
- Stored Procedures
- Triggers

## 6. SQL Operations

The project implements SQL operations including:

- SELECT
- WHERE
- ORDER BY
- COUNT()
- SUM()
- AVG()
- MAX()
- MIN()
- GROUP BY
- HAVING
- JOIN

## 7. Stored Procedures

### GetStudentDetails

Retrieves student and course information using the student's Roll Number.

```sql
CALL GetStudentDetails('CSE001');
```

### GetStudentMarks

Retrieves a student's subjects, marks, grades, and results.

```sql
CALL GetStudentMarks('CSE001');
```

## 8. Triggers

### CalculateDueAmount

Automatically calculates:

```text
DueAmount = TotalAmount - PaidAmount
```

when a new fee record is inserted.

### DecreaseBookCopies

Automatically decreases the available number of books when a book is issued.

## 9. Testing

The database was tested for:

- Primary key integrity
- Foreign key integrity
- NOT NULL constraints
- Trigger functionality
- Stored procedure functionality
- Data consistency
- Query performance

The `EXPLAIN` command was used to analyze SQL query execution.

## 10. Tools

**MySQL Workbench** was used for database creation, SQL execution, testing, stored procedures, and triggers.

**Draw.io** was used to design the ER diagram.

## 11. Conclusion

The College Management System successfully implements a relational database for managing major college operations. The system maintains relationships between different entities, reduces data redundancy through normalization, ensures data integrity using constraints, and provides useful data retrieval through SQL queries, stored procedures, and triggers.
