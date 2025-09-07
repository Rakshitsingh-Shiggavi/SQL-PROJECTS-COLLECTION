-- Step 1: Create the Database
CREATE DATABASE IF NOT EXISTS employee_data_cleaning;
USE employee_data_cleaning;

-- Step 2: Create the Table
CREATE TABLE employees (
    emp_id INT,
    full_name VARCHAR(100),
    department VARCHAR(50),
    email VARCHAR(100),
    salary DECIMAL(10, 2),
    join_date DATE
);

-- Step 3: Insert Dirty Sample Data
INSERT INTO employees (emp_id, full_name, department, email, salary, join_date) VALUES
(101, 'John Doe', 'HR', 'john.doe@example.com', 50000.00, '2020-01-15'),
(102, 'Jane Smith', 'IT', 'jane.smith@example.com', 75000.00, '2019-03-23'),
(103, 'Robert Brown', 'it', 'robert.b@example.com', NULL, '2021-07-01'),
(104, 'Emily Johnson', NULL, 'emily.j@example.com', 62000.00, '2018-11-30'),
(105, 'Chris Davis', 'Finance', 'chris.d@example.com', 70000.00, NULL),
(106, 'John Doe', 'HR', 'john.doe@example.com', 50000.00, '2020-01-15'), -- Duplicate
(107, 'Anna Lee', 'Finance', NULL, 69000.00, '2022-04-10'),
(108, 'Mike O''Neil', 'IT', 'mike.o@example.com', 68000.00, '2017-08-20'),
(109, '', 'Marketing', 'marketing@example.com', 64000.00, '2019-10-10'),
(110, 'Samantha Ray', 'MARKETING', 'sam.ray@example.com', 64000.00, '2021-01-01');+


-- 1. View all records to inspect the raw data
SELECT * FROM employees;

-- 2. Find duplicate employee IDs (this shouldn't happen in real-world data)
SELECT emp_id, COUNT(*) AS count
FROM employees
GROUP BY emp_id
HAVING COUNT(*) > 1;

-- 3. Remove duplicate rows (keeping the first one)
-- Note: This works best if you add an AUTO_INCREMENT ID to the table.
-- But for now, we use all columns to identify duplicates.
DELETE FROM employees
WHERE emp_id IN (
    SELECT emp_id FROM (
        SELECT emp_id
        FROM employees
        GROUP BY emp_id, full_name, department, emDELETE FROM employees
WHERE emp_id IN (
    DELETE FROM employees
WHERE emp_id IN (
    SELECT emp_id FROM (
        SELECT emp_id
        FROM employees
        GROUP BY emp_id, full_name, department, email, salary, join_date
        HAVING COUNT(*) > 1
    ) AS duplicates
)
AND full_name = 'John Doe'
AND email = 'john.doe@example.com'
LIMIT 1;
SELECT DISTINCT department FROM employees;

SELECT * FROM employees
WHERE department IS NULL
   OR email IS NULL
   OR salary IS NULL
   OR join_date IS NULL;
   
  DELETE FROM employees
WHERE TRIM(full_name) = ''
   OR TRIM(email) = '';


SET SQL_SAFE_UPDATES = 0;

UPDATE employees
SET department = 'UNKNOWN'
WHERE department IS NULL;

UPDATE employees
SET full_name = TRIM(full_name),
    department = TRIM(department),
    email = TRIM(email);
    
    DELETE FROM employees
WHERE TRIM(full_name) = ''
   OR TRIM(email) = '';


UPDATE employees
SET join_date = CURDATE()
WHERE join_date IS NULL;

select*from employees;


-- ✅ Disable Safe Updates Mode (Optional: required if you get Error 1175)
SET SQL_SAFE_UPDATES = 0;

-- ✅ 1. View the raw data
SELECT * FROM employees;

-- ✅ 2. Find duplicate employee IDs (should not be present in clean data)
SELECT emp_id, COUNT(*) AS count
FROM employees
GROUP BY emp_id
HAVING COUNT(*) > 1;

-- ✅ 3. Delete one of the duplicate rows (example: for John Doe duplicate)
DELETE FROM employees
WHERE emp_id = 106
  AND full_name = 'John Doe'
  AND email = 'john.doe@example.com'
  AND department = 'HR';

-- ✅ 4. Standardize department names to uppercase (e.g., 'it' → 'IT')
UPDATE employees
SET department = UPPER(department)
WHERE department IS NOT NULL;

-- ✅ 5. Trim extra spaces from full_name, department, and email
UPDATE employees
SET
    full_name = TRIM(full_name),
    department = TRIM(department),
    email = TRIM(email);

-- ✅ 6. Replace NULL or blank departments with 'UNKNOWN'
UPDATE employees
SET department = 'UNKNOWN'
WHERE department IS NULL OR TRIM(department) = '';

-- ✅ 7. Replace NULL salaries with the average salary of all employees
UPDATE employees
SET salary = (
    SELECT AVG(salary)
    FROM (SELECT salary FROM employees WHERE salary IS NOT NULL) AS avg_salaries
)
WHERE salary IS NULL;

-- ✅ 8. Replace NULL join_date with today's date
UPDATE employees
SET join_date = CURDATE()
WHERE join_date IS NULL;

-- ✅ 9. Delete rows where full_name or email is empty (blank string)
DELETE FROM employees
WHERE TRIM(full_name) = ''
   OR TRIM(email) = '';

-- ✅ 10. View the final cleaned data
SELECT * FROM employees;

-- ✅ (Optional) Turn safe updates back on
SET SQL_SAFE_UPDATES = 1;
