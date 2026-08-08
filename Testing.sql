-- Primary Key Integrity Test

INSERT INTO Student
(Roll_Number, CourseCode, Name, DOB, Gender, Email, Phone, Address, AdmissionDate)
VALUES
('CSE001', 'CSE101', 'Test Student', '2005-01-01', 'Male',
'test@gmail.com', '9999999999', 'Tirupati', '2026-08-05');

-- Foreign Key Integrity Test

INSERT INTO Student
(Roll_Number, CourseCode, Name, DOB, Gender, Email, Phone, Address, AdmissionDate)
VALUES
('TEST001', 'XYZ999', 'Test Student', '2005-01-01', 'Male',
'test@gmail.com', '9999999999', 'Tirupati', '2026-08-05');

-- NOT NULL Constraint Test

INSERT INTO Department
(DepartmentID, DepartmentName)
VALUES
(99, NULL);

-- Trigger Integrity Test

INSERT INTO Fee
(FeeID, Roll_Number, Semester, TotalAmount, PaidAmount, DueAmount, PaymentStatus)
VALUES
(7, 'CSE002', 3, 60000.00, 40000.00, 0.00, 'Partial');

SELECT FeeID, Roll_Number, TotalAmount, PaidAmount, DueAmount
FROM Fee
WHERE FeeID = 7;

-- Stored Procedure Test (students)

CALL GetStudentDetails('CSE001');

select * from student where roll_number='cse001';

-- Stored Procedure Test (marks)

CALL GetStudentMarks('CSE001');

-- Check Student-Course Consistency

SELECT s.Roll_Number, s.Name, s.CourseCode, c.CourseName
FROM Student s
JOIN Course c
    ON s.CourseCode = c.CourseCode;
    
    EXPLAIN
SELECT s.Name, c.CourseName
FROM Student s
JOIN Course c
ON s.CourseCode = c.CourseCode;