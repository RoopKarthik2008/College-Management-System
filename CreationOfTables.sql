-- creation of database
create database CollegeManagementSystem;
-- using of the database
use  CollegeManagementSystem;
-- creation of department
create table Department(
DepartmentID int primary key,
DepartmentName varchar(150) not null
);
-- creation of course
create table Course(
CourseCode varchar(100) primary key,
DepartmentID INT,
CourseName varchar(150) Not Null,
Credits int,
foreign key(DepartmentID) References department(DepartmentID)
);
-- student table
create table Student(
Roll_Number varchar(100) primary key,
CourseCode varchar(100),
Name varchar(75),
DOB date,
Gender Varchar(20),
Email varchar(60),
Phone varchar(15),
Address varchar(200),
AdmissionDate date,
foreign key(CourseCode) references Course(CourseCode)
);
-- staff table
create table Staff(
StaffID int primary key,
DepartmentID int,
Name varchar(50),
Qualification varchar(60),
Experience int,
Email varchar(100),
phone varchar(15),
foreign key (DepartmentID) references department(DepartmentID)
);
-- subject table
create table Subject(
SubjectID int primary key,
CourseCode varchar(100),
SubjectName varchar(150),
Semester int,
Credits int,
foreign key (CourseCode) references Course(CourseCode)
);
-- Enrollment table
create table Enrollment(
EnrollmentID int primary key,
Roll_Number varchar(100),
SubjectID int ,
Semester int,
AcademicYear varchar(50),
foreign key (Roll_Number) references Student(Roll_Number),
foreign key (SubjectID) references Subject(SubjectID)
);
-- Attendance table
create table Attendance(
AttendanceID int primary key,
Roll_Number varchar(100),
SubjectID int,
AttendanceDate date,
Status varchar(50),
foreign key (Roll_Number) references Student(Roll_Number),
Foreign key (SubjectID) references Subject(SubjectID)
);
-- Exam table
create table Exam(
ExamID int Primary key,
SubjectID int,
ExamName varchar(100),
ExamDate date,
MaxMarks int,
Foreign key (SubjectID) references Subject(SubjectID)
);
-- Marks table
create table Marks(
MarksID int primary key,
ExamID int ,
Roll_Number varchar(100),
MarksObtained int,
Grade char(2),
Result varchar(10),
foreign key (ExamID) references Exam(ExamID),
foreign key (Roll_Number) references Student(Roll_Number)
);
-- library table
create table Library(
BookID int primary key,
Title varchar(100),
Author varchar(100),
ISBN varchar(20),
Category varchar(100),
AvailableCopies int
);
-- Book issue table
create table Book_Issue(
IssueID int primary key,
BookID int,
Roll_Number varchar(100),
IssueDate date,
DueDate date,
ReturnDate Date,
foreign key (BookID) references Library (BookID),
foreign key (Roll_Number) references Student(Roll_Number)
);
-- Fee table
create table Fee(
FeeID int primary key,
Roll_Number varchar(100),
semester int,
TotalAmount decimal(10,2),
PaidAmount decimal(10,2),
DueAmount decimal(10,2),
PaymentStatus varchar(50),
foreign key (Roll_Number) references Student(Roll_Number)
);
