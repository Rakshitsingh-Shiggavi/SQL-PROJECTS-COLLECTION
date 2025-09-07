-- Step 1: Create the Database
CREATE DATABASE EducationAnalytics;

-- Use the database
USE EducationAnalytics;

-- Step 2: Create Students Table
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Gender ENUM('Male', 'Female', 'Other'),
    DOB DATE,
    GradeLevel VARCHAR(20),
    Demographics VARCHAR(100)
);

-- Step 3: Create Courses Table
CREATE TABLE Courses (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100),
    TeacherName VARCHAR(50),
    Credits INT
);

-- Step 4: Create Grades Table
CREATE TABLE Grades (
    GradeID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    GradeType ENUM('Exam', 'Assignment', 'Project', 'Other'),
    Score DECIMAL(5, 2),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- Step 5: Create Attendance Table
CREATE TABLE Attendance (
    AttendanceID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    Date DATE,
    Status ENUM('Present', 'Absent'),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- Step 6: Create Activities Table
CREATE TABLE Activities (
    ActivityID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    ActivityName VARCHAR(100),
    Achievement VARCHAR(100),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);



-- Insert into Students
INSERT INTO Students (FirstName, LastName, Gender, DOB, GradeLevel, Demographics)
VALUES 
('John', 'Doe', 'Male', '2005-08-15', 'Grade 10', 'Urban'),
('Jane', 'Smith', 'Female', '2004-06-20', 'Grade 11', 'Rural'),
('Alex', 'Brown', 'Other', '2006-01-10', 'Grade 9', 'Suburban');

-- Insert into Courses
INSERT INTO Courses (CourseName, TeacherName, Credits)
VALUES 
('Mathematics', 'Dr. Alan', 4),
('History', 'Prof. Baker', 3),
('Science', 'Dr. Carter', 4);

-- Insert into Grades
INSERT INTO Grades (StudentID, CourseID, GradeType, Score)
VALUES 
(1, 1, 'Exam', 85.5),
(2, 1, 'Exam', 78.0),
(1, 2, 'Assignment', 92.0);

-- Insert into Attendance
INSERT INTO Attendance (StudentID, CourseID, Date, Status)
VALUES 
(1, 1, '2025-01-15', 'Present'),
(2, 1, '2025-01-15', 'Absent');

-- Insert into Activities
INSERT INTO Activities (StudentID, ActivityName, Achievement)
VALUES 
(1, 'Debate', 'Won Regional Level'),
(2, 'Sports', 'Participated in Football League');



SELECT 
    c.CourseName, AVG(g.Score) AS AverageScore
FROM
    Grades g
        JOIN
    Courses c ON g.CourseID = c.CourseID
GROUP BY c.CourseName;



SELECT s.FirstName, s.LastName, COUNT(a.Status) AS TotalClasses, AVG(g.Score) AS AverageScore
FROM Attendance a
JOIN Grades g ON a.StudentID = g.StudentID
JOIN Students s ON a.StudentID = s.StudentID
WHERE a.Status = 'Present'
GROUP BY s.StudentID;


SELECT s.FirstName, s.LastName, c.CourseName, MAX(g.Score) AS TopScore
FROM Grades g
JOIN Students s ON g.StudentID = s.StudentID
JOIN Courses c ON g.CourseID = c.CourseID
GROUP BY c.CourseName;



