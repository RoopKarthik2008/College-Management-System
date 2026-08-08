-- student detail report(Procedure 1)

DELIMITER //

CREATE PROCEDURE GetStudentDetails(IN student_roll VARCHAR(100))
BEGIN
    SELECT 
        s.Roll_Number,
        s.Name,
        s.Email,
        s.Phone,
        c.CourseName,
        c.CourseCode
    FROM Student s
    JOIN Course c
        ON s.CourseCode = c.CourseCode
    WHERE s.Roll_Number = student_roll;
END //

DELIMITER ;


CALL GetStudentDetails('CE001');

-- student marks report (Procedure 2)
DELIMITER //

CREATE PROCEDURE GetStudentMarks(IN student_roll VARCHAR(100))
BEGIN
    SELECT
        s.Roll_Number,
        s.Name,
        sub.SubjectName,
        m.MarksObtained,
        m.Grade,
        m.Result
    FROM Student s
    JOIN Marks m
        ON s.Roll_Number = m.Roll_Number
    JOIN Exam e
        ON m.ExamID = e.ExamID
    JOIN Subject sub
        ON e.SubjectID = sub.SubjectID
    WHERE s.Roll_Number = student_roll;
END //

DELIMITER ;

call getstudentmarks('cse001');

-- Trigger 1: Automatically calculate due amount

DELIMITER //

CREATE TRIGGER CalculateDueAmount
BEFORE INSERT ON Fee
FOR EACH ROW
BEGIN
    SET NEW.DueAmount = NEW.TotalAmount - NEW.PaidAmount;
END //

DELIMITER ;

insert into fee (feeID, Roll_number, semester, totalamount, paidamount, dueamount, paymentstatus)
values(6, 'cse001' ,3, 50000.00, 30000.00, 0.00, 'Partial'); 

select * from fee where feeid=6;

-- trigger 2: decrease available copies when it is issued
DELIMITER //

CREATE TRIGGER DecreaseBookCopies
AFTER INSERT ON Book_Issue
FOR EACH ROW
BEGIN
    UPDATE Library
    SET AvailableCopies = AvailableCopies - 1
    WHERE BookID = NEW.BookID;
END //

DELIMITER ;

SELECT BookID, Title, AvailableCopies
FROM Library;

insert into book_issue(issueid, bookid,Roll_Number, issueDate, duedate, returndate)
values(6,701,'cse001', '2026-08-03','2026-08-17',null);

SELECT bookid, title, availablecopies FROM Library
WHERE BookID = 701;


select * from library;
