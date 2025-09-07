SELECT 'Hello, World!' AS message;
SHOW DATABASES;
CREATE DATABASE learning_db;
USE learning_db;
CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    grade VARCHAR(10)
);
INSERT INTO students (name, age, grade)
VALUES ('John Doe', 20, 'A');

SELECT * FROM students;

UPDATE students
SET grade = 'A+'
WHERE name = 'John Doe';

DELETE FROM students
WHERE name = 'John Doe';

INSERT INTO students (name, age, grade)
VALUES 
('Alice', 22, 'B'),
('Bob', 21, 'C'),
('Charlie', 23, 'A');

SELECT * FROM students
ORDER BY age ASC;

SELECT * FROM students
ORDER BY grade DESC;

SELECT * FROM students
WHERE age > 21
ORDER BY age ASC;

SELECT * FROM students
WHERE grade = 'A';

SELECT grade, COUNT(*) AS grade_count
FROM students
GROUP BY grade;

SELECT grade, COUNT(*) AS grade_count
FROM students
GROUP BY grade
HAVING COUNT(*) > 1;

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100),
    student_id INT
);

INSERT INTO courses (course_name, student_id)
VALUES
('Mathematics', 1),
('Physics', 2),
('Chemistry', 3),
('Mathematics', 2);

SELECT students.name, students.age, courses.course_name
FROM students
INNER JOIN courses ON students.id = courses.student_id;

SELECT students.name, students.age, courses.course_name
FROM students
LEFT JOIN courses ON students.id = courses.student_id;

SELECT students.name, courses.course_name
FROM students
RIGHT JOIN courses ON students.id = courses.student_id;

-- This query combines the results of a LEFT JOIN and a RIGHT JOIN using UNION to simulate a FULL OUTER JOIN.
SELECT students.name, courses.course_name
FROM students
LEFT JOIN courses ON students.id = courses.student_id
UNION
SELECT students.name, courses.course_name
FROM students
RIGHT JOIN courses ON students.id = courses.student_id;

-- This query performs an INNER JOIN between students and courses using the ON clause.
SELECT students.name, courses.course_name
FROM students
INNER JOIN courses ON students.id = courses.student_id;

-- Add a mentor_id column to the students table to simulate mentoring relationship.
ALTER TABLE students
ADD COLUMN mentor_id INT;

-- This query joins the students table to itself to show each student and their mentor (if any).
SELECT s1.name AS student_name, s2.name AS mentor_name
FROM students s1
LEFT JOIN students s2 ON s1.mentor_id = s2.id;

-- This query combines the results of two SELECT statements, removing duplicates.
SELECT name FROM students
UNION
SELECT course_name FROM courses;
-- This query combines the results of two SELECT statements, including all duplicates.
SELECT name FROM students
UNION ALL
SELECT course_name FROM courses;

-- This query returns the names of students who are enrolled in the Math course.
SELECT name
FROM students
WHERE id IN (SELECT student_id FROM courses WHERE course_name = 'Math');

-- This query returns the names of students who scored above the average grade in their course.
SELECT name
FROM students s
WHERE grade > (
    SELECT AVG(grade) 
    FROM courses c 
    WHERE s.id = c.student_id
);

-- This query finds students who are enrolled in at least one course.
SELECT name
FROM students s
WHERE EXISTS (
    SELECT 1
    FROM courses c
    WHERE s.id = c.student_id
);

-- This query finds students who are not enrolled in any course.
SELECT name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM courses c
    WHERE s.id = c.student_id
);

-- This query creates an index on the name column of the students table.
CREATE INDEX idx_name ON students (name);

-- This query drops the index on the name column from the students table.
DROP INDEX idx_name ON students;

Select * from students;
select * from courses;
-- Transaction and commit
START TRANSACTION;    -- Start the transaction
UPDATE students       -- Update a record in the students table
SET grade = 'A+' 
WHERE name = 'John Doe';
COMMIT;               -- Commit the changes made during the transaction

-- Transaction and rollback
START TRANSACTION;    -- Start the transaction
UPDATE students       -- Update a record in the students table
SET grade = 'A+' 
WHERE name = 'John Doe';
ROLLBACK;             -- Rollback the changes made during the transaction

START TRANSACTION;

-- This sets a savepoint within the transaction
SAVEPOINT savepoint_name;
INSERT INTO students (name, grade) VALUES ('Alice', 'B');
ROLLBACK TO SAVEPOINT savepoint_name;
COMMIT;

-- Creating an index on the 'name' column of the 'students' table to optimize query performance for searches
CREATE INDEX idx_name ON students (name);
-- Dropping an index from the 'students' table when it's no longer needed
DROP INDEX idx_name ON students;

-- Creating a view that shows the names and grades of students
CREATE VIEW student_grades AS
SELECT name, grade
FROM students;
-- Selecting data from the view created above
SELECT * FROM student_grades;

-- Subquery to find students who have a grade higher than the average grade
SELECT name, grade 
FROM students
WHERE grade > (SELECT AVG(grade) FROM students);
-- Correlated subquery to find students whose grade is higher than the average grade of the same course

Select * from students;
-- Subquery to find students who have a grade higher than the average grade
SELECT name, grade
FROM students
WHERE grade > (SELECT AVG(grade) FROM students);

ALTER TABLE students
ADD COLUMN course_id INT;

-- Creating a temporary table to store students' names and grades temporarily
CREATE TEMPORARY TABLE temp_students AS
SELECT name, grade
FROM students;

-- Selecting data from the temporary table
SELECT * FROM temp_students;

-- Dropping the temporary table after use
DROP TEMPORARY TABLE temp_students;

-- Using EXPLAIN to see the execution plan of a SELECT query
EXPLAIN SELECT * FROM students WHERE grade = 'A';

-- Creating an index on the 'name' column of the 'students' table
CREATE INDEX idx_name ON students(name);

-- A query that benefits from the 'name' index
SELECT * FROM students WHERE name = 'John Doe';
-- Dropping the index 'idx_name'
DROP INDEX idx_name ON students;

-- Setting isolation level for a transaction
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Starting a transaction
BEGIN;

-- Performing queries within the transaction
UPDATE students SET grade = 'B' WHERE name = 'John Doe';

-- Committing the transaction (making changes permanent)
COMMIT;

-- Or rolling back the transaction if there's an error
ROLLBACK;

-- Creating a simple stored procedure
DELIMITER $$

CREATE PROCEDURE GetAllStudents()
BEGIN
    SELECT * FROM students;
END$$

DELIMITER ;

-- Calling the procedure
CALL GetAllStudents();

-- Dropping a procedure
DROP PROCEDURE GetAllStudents;

-- Drop the existing function
DROP FUNCTION IF EXISTS get_average_grade;

-- Recreate the function
DELIMITER $$

CREATE FUNCTION get_average_grade(input_course_id INT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    DECLARE avg_grade FLOAT;
    SELECT AVG(grade) INTO avg_grade 
    FROM students 
    WHERE course_id = input_course_id;
    RETURN avg_grade;
END$$

DELIMITER ;

SELECT get_average_grade(1);

-- Create a trigger that updates a log whenever a student record is updated
DELIMITER $$

CREATE TRIGGER update_student_log
AFTER UPDATE ON students
FOR EACH ROW
BEGIN
    INSERT INTO student_update_log(student_id, old_grade, new_grade, update_time)
    VALUES (OLD.id, OLD.grade, NEW.grade, NOW());
END$$

DELIMITER ;

-- Create an index on the 'name' column of the 'students' table to speed up searches
CREATE INDEX idx_student_name ON students (name);

DROP INDEX idx_student_name ON students;
CREATE INDEX idx_student_name ON students(student_name);

-- Understanding Triggers
CREATE TABLE audit_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(50),
    table_name VARCHAR(50),
    action_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Change the delimiter
DELIMITER $$

-- Create the trigger to log inserts into the students table
CREATE TRIGGER log_student_insert
AFTER INSERT ON students
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (action, table_name) 
    VALUES ('INSERT', 'students');
END$$

-- Change the delimiter back to semicolon
DELIMITER ;

