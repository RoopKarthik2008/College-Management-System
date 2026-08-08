-- using the database
use collegemanagementsystem;
-- inserting to the department
INSERT INTO Department (DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science and Engineering'),
(2, 'Electronics and Communication Engineering'),
(3, 'Mechanical Engineering'),
(4, 'Civil Engineering'),
(5, 'Electrical and Electronics Engineering');
-- checking
select * from department;
-- inserting to the course
INSERT INTO Course (CourseCode, DepartmentID, CourseName, Credits)
VALUES
('CSE101', 1, 'B.Tech Computer Science and Engineering', 160),
('ECE101', 2, 'B.Tech Electronics and Communication Engineering', 160),
('ME101', 3, 'B.Tech Mechanical Engineering', 160),
('CE101', 4, 'B.Tech Civil Engineering', 160),
('EEE101', 5, 'B.Tech Electrical and Electronics Engineering', 160);
-- checking
select * from course;
-- inserting to the student
INSERT INTO Student
(Roll_Number, CourseCode, Name, DOB, Gender, Email, Phone, Address, AdmissionDate)
VALUES
('CSE001', 'CSE101', 'Rahul Kumar', '2005-05-15', 'Male',
 'rahul@gmail.com', '9876543210', 'Tirupati', '2023-08-01'),
('CSE002', 'CSE101', 'Priya Sharma', '2005-08-20', 'Female',
 'priya@gmail.com', '9876543211', 'Chittoor', '2023-08-01'),
('ECE001', 'ECE101', 'Arjun Reddy', '2004-11-10', 'Male',
 'arjun@gmail.com', '9876543212', 'Tirupati', '2023-08-01'),
('ME001', 'ME101', 'Kiran Kumar', '2005-02-18', 'Male',
 'kiran@gmail.com', '9876543213', 'Kadapa', '2023-08-01'),
('CE001', 'CE101', 'Sneha Reddy', '2005-07-25', 'Female',
 'sneha@gmail.com', '9876543214', 'Nellore', '2023-08-01');
 -- checking
 select * from student;
 -- inserting to the staff
 INSERT INTO Staff
(StaffID, DepartmentID, Name, Qualification, Experience, Email, Phone)
VALUES
(101, 1, 'Dr. Ravi Kumar', 'M.Tech', 10, 'ravi@college.com', '9876500001'),
(102, 2, 'Dr. Suresh Rao', 'Ph.D', 12, 'suresh@college.com', '9876500002'),
(103, 3, 'Prof. Mahesh Kumar', 'M.Tech', 8, 'mahesh@college.com', '9876500003'),
(104, 4, 'Prof. Anil Reddy', 'M.Tech', 7, 'anil@college.com', '9876500004'),
(105, 5, 'Dr. Priya Sharma', 'Ph.D', 11, 'priya@college.com', '9876500005');
-- checking
select * from staff;
-- inserting into subjects
INSERT INTO Subject
(SubjectID, CourseCode, SubjectName, Semester, Credits)
VALUES
(201, 'CSE101', 'Database Management Systems', 3, 4),
(202, 'CSE101', 'Data Structures', 3, 4),
(203, 'CSE101', 'Computer Networks', 4, 4),
(204, 'ECE101', 'Digital Electronics', 3, 4),
(205, 'ECE101', 'Signals and Systems', 3, 4),
(206, 'ME101', 'Thermodynamics', 3, 4),
(207, 'ME101', 'Engineering Mechanics', 3, 4),
(208, 'CE101', 'Structural Engineering', 3, 4),
(209, 'CE101', 'Surveying', 3, 4),
(210, 'EEE101', 'Power Station Systems', 3, 4);
-- checking 
select * from subject;
-- inserting into enrollment
INSERT INTO Enrollment
(EnrollmentID, Roll_Number, SubjectID, Semester, AcademicYear)
VALUES
(301, 'CSE001', 201, 3, '2025-26'),
(302, 'CSE001', 202, 3, '2025-26'),
(303, 'CSE001', 203, 4, '2025-26'),
(304, 'CSE002', 201, 3, '2025-26'),
(305, 'CSE002', 202, 3, '2025-26'),
(306, 'CSE002', 203, 4, '2025-26'),
(307, 'ECE001', 204, 3, '2025-26'),
(308, 'ECE001', 205, 3, '2025-26'),
(309, 'ME001', 206, 3, '2025-26'),
(310, 'ME001', 207, 3, '2025-26'),
(311, 'CE001', 208, 3, '2025-26'),
(312, 'CE001', 209, 3, '2025-26');
-- checking
select * from enrollment;
-- inserting to attendance
INSERT INTO Attendance
(AttendanceID, Roll_Number, SubjectID, AttendanceDate, Status)
VALUES
(401, 'CSE001', 201, '2026-07-01', 'Present'),
(402, 'CSE001', 201, '2026-07-02', 'Present'),
(403, 'CSE001', 201, '2026-07-03', 'Absent'),
(404, 'CSE001', 202, '2026-07-01', 'Present'),
(405, 'CSE001', 202, '2026-07-02', 'Present'),
(406, 'CSE002', 201, '2026-07-01', 'Present'),
(407, 'CSE002', 201, '2026-07-02', 'Absent'),
(408, 'CSE002', 202, '2026-07-01', 'Present'),
(409, 'CSE002', 202, '2026-07-02', 'Present'),
(410, 'ECE001', 204, '2026-07-01', 'Present'),
(411, 'ECE001', 204, '2026-07-02', 'Absent'),
(412, 'ECE001', 205, '2026-07-01', 'Present'),
(413, 'ME001', 206, '2026-07-01', 'Present'),
(414, 'ME001', 206, '2026-07-02', 'Present'),
(415, 'ME001', 207, '2026-07-01', 'Absent'),
(416, 'CE001', 208, '2026-07-01', 'Present'),
(417, 'CE001', 208, '2026-07-02', 'Present'),
(418, 'CE001', 209, '2026-07-01', 'Present');
-- checking
select * from Attendance;
-- inserting into exam
INSERT INTO Exam
(ExamID, SubjectID, ExamName, ExamDate, MaxMarks)
VALUES
(501, 201, 'Mid Term Examination', '2026-07-10', 50),
(502, 202, 'Mid Term Examination', '2026-07-11', 50),
(503, 203, 'Mid Term Examination', '2026-07-12', 50),
(504, 204, 'Mid Term Examination', '2026-07-10', 50),
(505, 205, 'Mid Term Examination', '2026-07-11', 50),
(506, 206, 'Mid Term Examination', '2026-07-10', 50),
(507, 207, 'Mid Term Examination', '2026-07-11', 50),
(508, 208, 'Mid Term Examination', '2026-07-10', 50),
(509, 209, 'Mid Term Examination', '2026-07-11', 50),
(510, 210, 'Mid Term Examination', '2026-07-12', 50);
-- checking
select * from exam;
-- inserting into Marks
INSERT INTO Marks
(MarksID, ExamID, Roll_Number, MarksObtained, Grade, Result)
VALUES
(601, 501, 'CSE001', 45, 'A+', 'Pass'),
(602, 501, 'CSE002', 38, 'A', 'Pass'),
(603, 502, 'CSE001', 42, 'A+', 'Pass'),
(604, 502, 'CSE002', 35, 'B+', 'Pass'),
(605, 503, 'CSE001', 40, 'A', 'Pass'),
(606, 503, 'CSE002', 32, 'B', 'Pass'),
(607, 504, 'ECE001', 44, 'A+', 'Pass'),
(608, 505, 'ECE001', 39, 'A', 'Pass'),
(609, 506, 'ME001', 36, 'B+', 'Pass'),
(610, 507, 'ME001', 41, 'A', 'Pass'),
(611, 508, 'CE001', 43, 'A+', 'Pass'),
(612, 509, 'CE001', 37, 'B+', 'Pass');
-- checking
select * from marks;
-- inserting into Library
INSERT INTO Library
(BookID, Title, Author, ISBN, Category, AvailableCopies)
VALUES
(701, 'Database System Concepts', 'Abraham Silberschatz', '9780073523323', 'Database', 5),
(702, 'Data Structures and Algorithms', 'Thomas H. Cormen', '9780262033848', 'Computer Science', 4),
(703, 'Computer Networks', 'Andrew S. Tanenbaum', '9780132126953', 'Networking', 6),
(704, 'Operating System Concepts', 'Abraham Silberschatz', '9781118063330', 'Operating Systems', 3),
(705, 'Digital Electronics', 'Morris Mano', '9780131989238', 'Electronics', 5),
(706, 'Engineering Mechanics', 'R. S. Khurmi', '9788121925767', 'Mechanical', 4),
(707, 'Thermodynamics', 'Yunus Cengel', '9780073398174', 'Mechanical', 3),
(708, 'Structural Engineering', 'S. Ramamrutham', '9789352606374', 'Civil', 4),
(709, 'Power Systems', 'P. S. R. Murthy', '9788120340401', 'Electrical', 5),
(710, 'Signals and Systems', 'Alan V. Oppenheim', '9780138147570', 'Electronics', 3);
-- checking
select * from Library;
-- inserting into Book issue
INSERT INTO Book_Issue
(IssueID, BookID, Roll_Number, IssueDate, DueDate, ReturnDate)
VALUES
(801, 701, 'CSE001', '2026-07-01', '2026-07-15', '2026-07-12'),
(802, 702, 'CSE001', '2026-07-02', '2026-07-16', NULL),
(803, 703, 'CSE002', '2026-07-03', '2026-07-17', '2026-07-15'),
(804, 704, 'CSE002', '2026-07-04', '2026-07-18', NULL),
(805, 705, 'ECE001', '2026-07-01', '2026-07-15', '2026-07-10'),
(806, 710, 'ECE001', '2026-07-05', '2026-07-19', NULL),
(807, 706, 'ME001', '2026-07-02', '2026-07-16', '2026-07-14'),
(808, 707, 'ME001', '2026-07-06', '2026-07-20', NULL),
(809, 708, 'CE001', '2026-07-03', '2026-07-17', '2026-07-13'),
(810, 709, 'CE001', '2026-07-07', '2026-07-21', NULL);
-- checking
select * from book_issue;
-- inserting into fee
INSERT INTO Fee
(FeeID, Roll_Number, Semester, TotalAmount, PaidAmount, DueAmount, PaymentStatus)
VALUES
(901, 'CSE001', 3, 85000.00, 85000.00, 0.00, 'Paid'),
(902, 'CSE002', 3, 85000.00, 75000.00, 10000.00, 'Pending'),
(903, 'ECE001', 3, 85000.00, 85000.00, 0.00, 'Paid'),
(904, 'ME001', 3, 80000.00, 70000.00, 10000.00, 'Pending'),
(905, 'CE001', 3, 80000.00, 80000.00, 0.00, 'Paid');
-- checking
select * from fee;