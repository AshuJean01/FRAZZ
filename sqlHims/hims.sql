
create DATABASE Ajuatah;
-- ==========================================================
-- 1. DATA DEFINITION LANGUAGE (DDL) - CREATE TABLES
-- ==========================================================
use Ajuatah;

-- Drop tables if they exist to allow for safe re-running of the script
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Lecturer;


-- Table: Lecturer
CREATE TABLE Lecturer (
    LecturerID INT PRIMARY KEY,         -- Primary Key: Unique identifier for the lecturer
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Department VARCHAR(50),
    Email VARCHAR(100) UNIQUE
);

-- Table: Course
CREATE TABLE Course (
    CourseID CHAR(6) PRIMARY KEY,       -- Primary Key: e.g., 'CS101', 'MA205'
    CourseName VARCHAR(100) NOT NULL,
    Credits INT CHECK (Credits > 0),    -- Ensures credits is positive
    LecturerID INT,                     -- Foreign Key to link to the Lecturer table
    
    FOREIGN KEY (LecturerID) REFERENCES Lecturer(LecturerID)
);

-- Table: Student
CREATE TABLE Student (
    StudentID INT PRIMARY KEY,          -- Primary Key: Unique identifier for the student
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    DateOfBirth DATE,
    Email VARCHAR(100) UNIQUE
);

-- Table: Enrollment (Many-to-Many relationship between Student and Course)
CREATE TABLE Enrollment (
    StudentID INT,                      -- Foreign Key to link to the Student table
    CourseID CHAR(6),                   -- Foreign Key to link to the Course table
    EnrollmentDate DATE DEFAULT CURRENT_DATE,
    Grade CHAR(2),                      -- e.g., 'A+', 'B', 'C-'
    
    -- Composite Primary Key
    PRIMARY KEY (StudentID, CourseID),
    
    -- Foreign Key constraints
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);


-- ==========================================================
-- 2. DATA MANIPULATION LANGUAGE (DML) - INSERT SAMPLE DATA
-- ==========================================================

-- Insert data into Lecturer
INSERT INTO Lecturer (LecturerID, FirstName, LastName, Department, Email) VALUES
(101, 'Dr.', 'Smith', 'Computer Science', 'smith@school.edu'),
(102, 'Prof.', 'Johnson', 'Mathematics', 'johnson@school.edu'),
(103, 'Ms.', 'Lee', 'Literature', 'lee@school.edu');

-- Insert data into Course
INSERT INTO Course (CourseID, CourseName, Credits, LecturerID) VALUES
('CS101', 'Intro to Programming', 3, 101),
('MA205', 'Calculus I', 4, 102),
('EN102', 'Modern Fiction', 3, 103),
('CS303', 'Database Systems', 3, 101);

-- Insert data into Student
INSERT INTO Student (StudentID, FirstName, LastName, DateOfBirth, Email) VALUES
(1, 'Alice', 'Brown', '2004-05-15', 'alice.b@mail.com'),
(2, 'Bob', 'Green', '2003-11-22', 'bob.g@mail.com'),
(3, 'Charlie', 'Davis', '2005-01-01', 'charlie.d@mail.com'),
(4, 'Diana', 'Evans', '2004-09-30', 'diana.e@mail.com');

-- Insert data into Enrollment
INSERT INTO Enrollment (StudentID, CourseID, Grade) VALUES
(1, 'CS101', 'A'),      -- Alice in Programming
(1, 'MA205', 'B+'),     -- Alice in Calculus
(2, 'CS101', 'A-'),     -- Bob in Programming
(3, 'MA205', 'C'),      -- Charlie in Calculus
(3, 'EN102', 'B'),      -- Charlie in Fiction
(4, 'CS303', NULL),     -- Diana in Database Systems (Grade pending)
(4, 'MA205', 'A+');     -- Diana in Calculus

-- ==========================================================
-- END OF SCRIPT
-- ==========================================================