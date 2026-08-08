-- Database
use collegemanagementsystem;

-- SQL Queries
select * from Student;

-- joining
SELECT s.Name, c.CourseName
FROM Student s
JOIN Course c
ON s.CourseCode = c.CourseCode;

-- Basic SELECT Queries
-- Display student names and email
SELECT Name, Email
FROM Student;

-- Display all courses
SELECT * FROM Course;

-- Display all staff members
SELECT StaffID, Name, Qualification, Experience
FROM Staff;

-- Display all available books

SELECT BookID, Title, Author, AvailableCopies
FROM Library;

-- WHERE Condition
-- Find students from CSE

SELECT *
FROM Student
WHERE CourseCode = 'CSE101';

-- find students who are female

SELECT Name, Email
FROM Student
WHERE Gender = 'Female';

-- Find students admitted after a particular date

SELECT Name, AdmissionDate
FROM Student
WHERE AdmissionDate > '2023-01-01';

-- ORDER BY

-- Students in alphabetical order

SELECT Roll_Number, Name
FROM Student
ORDER BY Name ASC;

-- Staff by experience

SELECT Name, Experience
FROM Staff
ORDER BY Experience DESC;

-- Aggregation function

-- Count total students

SELECT COUNT(*) AS Total_Students
FROM Student;

-- Count students in each course

SELECT CourseCode, COUNT(*) AS Total_Students
FROM Student
GROUP BY CourseCode;

-- Find highest marks

SELECT MAX(MarksObtained) AS Highest_Marks
FROM Marks;

-- Find lowest marks

SELECT MIN(MarksObtained) AS Lowest_Marks
FROM Marks;

-- Find average marks

SELECT AVG(MarksObtained) AS Average_Marks
FROM Marks;

-- Find total fees collected

SELECT SUM(PaidAmount) AS Total_Fees_Collected
FROM Fee;

-- groupby function
-- Students with more than one student in a course

SELECT CourseCode, COUNT(*) AS Total_Students
FROM Student
GROUP BY CourseCode
HAVING COUNT(*) > 1;

-- joining the tables
-- Student + Course + Subject

SELECT s.Name, c.CourseName, sub.SubjectName
FROM Student s
JOIN Course c
    ON s.CourseCode = c.CourseCode
JOIN Enrollment e
    ON s.Roll_Number = e.Roll_Number
JOIN Subject sub
    ON e.SubjectID = sub.SubjectID;

-- Student marks report

SELECT s.Name, sub.SubjectName,
       m.MarksObtained, m.Grade, m.Result
FROM Student s
JOIN Marks m
    ON s.Roll_Number = m.Roll_Number
JOIN Exam ex
    ON m.ExamID = ex.ExamID
JOIN Subject sub
    ON ex.SubjectID = sub.SubjectID;