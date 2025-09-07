CREATE DATABASE StudentGradesAttendance;
USE StudentGradesAttendance;

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    student_email VARCHAR(100),
    student_phone VARCHAR(15),
    enrollment_status VARCHAR(50) NOT NULL
);
-- Create the courses table with fields for course ID, course name, and instructor
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,    -- Unique ID for each course
    course_name VARCHAR(100) NOT NULL,            -- Name of the course (cannot be empty)
    instructor_name VARCHAR(100) NOT NULL         -- Name of the instructor (cannot be empty)
);
-- Create the enrollments table to link students to courses with an enrollment date
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,  -- Unique ID for each enrollment
    student_id INT NOT NULL,                       -- Student ID (cannot be empty)
    course_id INT NOT NULL,                        -- Course ID (cannot be empty)
    enrollment_date DATE NOT NULL,                 -- Date when the student enrolled
    FOREIGN KEY (student_id) REFERENCES students(student_id),  -- Link to students table
    FOREIGN KEY (course_id) REFERENCES courses(course_id)     -- Link to courses table
);
-- Create the grades table to store grades for each student in each course
CREATE TABLE grades (
    grade_id INT AUTO_INCREMENT PRIMARY KEY,      -- Unique ID for each grade entry
    student_id INT NOT NULL,                       -- Student ID (cannot be empty)
    course_id INT NOT NULL,                        -- Course ID (cannot be empty)
    assignment_grade DECIMAL(5,2),                 -- Grade for assignments (e.g., 85.5)
    midterm_grade DECIMAL(5,2),                    -- Grade for midterm exams (e.g., 78.0)
    final_grade DECIMAL(5,2),                      -- Grade for final exams (e.g., 92.0)
    overall_grade DECIMAL(5,2),                    -- Final calculated grade (e.g., 88.5)
    FOREIGN KEY (student_id) REFERENCES students(student_id),  -- Link to students table
    FOREIGN KEY (course_id) REFERENCES courses(course_id)     -- Link to courses table
);
-- Create the attendance table to track student attendance for each class session
CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,   -- Unique ID for each attendance entry
    student_id INT NOT NULL,                         -- Student ID (cannot be empty)
    course_id INT NOT NULL,                          -- Course ID (cannot be empty)
    attendance_date DATE NOT NULL,                   -- Date of the class session
    attendance_status VARCHAR(20) NOT NULL,          -- Status of attendance (e.g., 'Present', 'Absent')
    FOREIGN KEY (student_id) REFERENCES students(student_id),  -- Link to students table
    FOREIGN KEY (course_id) REFERENCES courses(course_id)     -- Link to courses table
);
-- Insert sample data into the students table
INSERT INTO students (student_name, student_email, student_phone, enrollment_status) 
VALUES 
('John Doe', 'john@example.com', '123-456-7890', 'Active'),
('Jane Smith', 'jane@example.com', '098-765-4321', 'Active'),
('Alice Brown', 'alice@example.com', '555-123-4567', 'Inactive');

-- Insert sample data into the courses table
INSERT INTO courses (course_name, instructor_name) 
VALUES 
('Mathematics', 'Dr. A. Johnson'),
('Physics', 'Prof. B. Miller'),
('Chemistry', 'Dr. C. Lee');

-- Insert sample data into the enrollments table
INSERT INTO enrollments (student_id, course_id, enrollment_date) 
VALUES 
(1, 1, '2024-01-15'),
(1, 2, '2024-01-15'),
(2, 1, '2024-02-01'),
(3, 3, '2024-03-01');

-- Insert sample data into the grades table
INSERT INTO grades (student_id, course_id, assignment_grade, midterm_grade, final_grade, overall_grade) 
VALUES 
(1, 1, 85.5, 88.0, 90.0, 87.8),
(1, 2, 78.0, 82.5, 85.0, 80.2),
(2, 1, 92.0, 88.5, 91.0, 90.5),
(3, 3, 75.0, 80.0, 78.0, 77.0);

-- Insert sample data into the attendance table
INSERT INTO attendance (student_id, course_id, attendance_date, attendance_status) 
VALUES 
(1, 1, '2024-01-15', 'Present'),
(1, 2, '2024-01-15', 'Absent'),
(2, 1, '2024-02-01', 'Present'),
(3, 3, '2024-03-01', 'Present');
-- Retrieve all student information
SELECT * FROM students;
-- Retrieve all course names and their instructors
SELECT * FROM courses;
-- Retrieve students enrolled in the Mathematics course
SELECT s.student_name 
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Mathematics';

-- Retrieve grades for the student John Doe
SELECT g.assignment_grade, g.midterm_grade, g.final_grade, g.overall_grade
FROM grades g
JOIN students s ON g.student_id = s.student_id
WHERE s.student_name = 'John Doe';

-- Retrieve attendance for John Doe in the Mathematics course
SELECT a.attendance_date, a.attendance_status
FROM attendance a
JOIN students s ON a.student_id = s.student_id
JOIN courses c ON a.course_id = c.course_id
WHERE s.student_name = 'John Doe' AND c.course_name = 'Mathematics';

-- Calculate the average overall grade for students in the Mathematics course
SELECT AVG(g.overall_grade) AS average_grade
FROM grades g
JOIN courses c ON g.course_id = c.course_id
WHERE c.course_name = 'Mathematics';

-- Count the number of students who attended each course
SELECT c.course_name, COUNT(a.student_id) AS total_attendance
FROM attendance a
JOIN courses c ON a.course_id = c.course_id
WHERE a.attendance_status = 'Present'
GROUP BY c.course_name;

-- Find students who have missed more than 3 classes in any course
SELECT s.student_name, COUNT(a.attendance_id) AS missed_classes
FROM attendance a
JOIN students s ON a.student_id = s.student_id
WHERE a.attendance_status = 'Absent'
GROUP BY s.student_name
HAVING missed_classes > 3;

-- Find the top 3 students with the highest overall grades in each course
SELECT c.course_name, s.student_name, g.overall_grade
FROM grades g
JOIN students s ON g.student_id = s.student_id
JOIN courses c ON g.course_id = c.course_id
ORDER BY c.course_name, g.overall_grade DESC
LIMIT 3;

-- List students who are not enrolled in any course
SELECT s.student_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.course_id IS NULL;

