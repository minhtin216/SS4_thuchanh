CREATE DATABASE elearning_dtb;
USE elearning_dtb;

CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    BirthDate DATE,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(150) NOT NULL,
    Description TEXT,
    Sessions INT CHECK (Sessions > 0),
    InstructorID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);

CREATE TABLE Enrollment (
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE NOT NULL,
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE Result (
    StudentID INT,
    CourseID INT,
    MidtermScore DECIMAL(4,2) CHECK (MidtermScore >= 0 AND MidtermScore <= 10),
    FinalScore DECIMAL(4,2) CHECK (FinalScore >= 0 AND FinalScore <= 10),
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

INSERT INTO Instructor (InstructorID, FullName, Email) VALUES
(1, 'Nguyen Van A', 'nguyenvana@university.edu.vn'),
(2, 'Tran Thi B', 'tranthib@university.edu.vn'),
(3, 'Le Van C', 'levanc@university.edu.vn'),
(4, 'Pham Thi D', 'phamthid@university.edu.vn'),
(5, 'Hoang Van E', 'hoangvane@university.edu.vn');

INSERT INTO Course (CourseID, CourseName, Description, Sessions, InstructorID) VALUES
(101, 'Lap trinh C++', 'Kien thuc co ban va nang cao ve C++', 30, 1),
(102, 'Co so du lieu', 'Thiet ke CSDL va SQL', 45, 2),
(103, 'Mang may tinh', 'Kien truc va giao thuc mang', 30, 3),
(104, 'Lap trinh Web', 'HTML, CSS, JavaScript', 40, 4),
(105, 'Cau truc du lieu', 'CTDL va Giai thuat', 45, 5);

INSERT INTO Student (StudentID, FullName, BirthDate, Email) VALUES
(2023001, 'Nguyen Ngoc Gia Bao', '2008-05-15', 'giabao@student.edu.vn'),
(2023002, 'Le Hoang Nam', '2008-08-20', 'hoangnam@student.edu.vn'),
(2023003, 'Tran Mai Anh', '2008-01-10', 'maianh@student.edu.vn'),
(2023004, 'Pham Gia Huy', '2008-11-25', 'giahuy@student.edu.vn'),
(2023005, 'Vu Thuy Linh', '2008-07-08', 'thuylinh@student.edu.vn');

INSERT INTO Enrollment (StudentID, CourseID, EnrollmentDate) VALUES
(2023001, 101, '2026-01-15'),
(2023001, 102, '2026-01-15'),
(2023002, 103, '2026-01-16'),
(2023003, 104, '2026-01-17'),
(2023004, 105, '2026-01-18'),
(2023005, 101, '2026-01-19');

INSERT INTO Result (StudentID, CourseID, MidtermScore, FinalScore) VALUES
(2023001, 101, 8.5, 9.0),
(2023001, 102, 7.0, 8.5),
(2023002, 103, 6.5, 7.0),
(2023003, 104, 9.0, 9.5);

UPDATE Student
SET Email = 'giabao.new@student.edu.vn'
WHERE StudentID = 2023001;

UPDATE Course
SET Description = 'Thiet ke CSDL quan he va truy van SQL nang cao'
WHERE CourseID = 102;

UPDATE Result
SET FinalScore = 9.5
WHERE StudentID = 2023001 AND CourseID = 101;

DELETE FROM Result 
WHERE StudentID = 2023005 AND CourseID = 101;

DELETE FROM Enrollment 
WHERE StudentID = 2023005 AND CourseID = 101;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;