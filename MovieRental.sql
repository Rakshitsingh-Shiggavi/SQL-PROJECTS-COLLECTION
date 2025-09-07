CREATE DATABASE MovieRental;
USE MovieRental;

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,  -- Unique ID for each customer
    first_name VARCHAR(50),                      -- Customer's first name
    last_name VARCHAR(50),                       -- Customer's last name
    email VARCHAR(100),                          -- Customer's email address
    phone VARCHAR(20),                           -- Customer's phone number
    address VARCHAR(255)                         -- Customer's address
);

CREATE TABLE Movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,  -- Unique ID for each movie
    title VARCHAR(100),                        -- Movie title
    genre VARCHAR(50),                         -- Genre of the movie
    release_year INT,                          -- Release year of the movie
    rental_price DECIMAL(10, 2)                -- Rental price for the movie
);

CREATE TABLE Rentals (
    rental_id INT AUTO_INCREMENT PRIMARY KEY,  -- Unique ID for each rental transaction
    customer_id INT,                           -- Customer ID from the Customers table
    movie_id INT,                              -- Movie ID from the Movies table
    rental_date DATE,                          -- Date when the movie was rented
    return_date DATE,                          -- Date when the movie was returned
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),  -- Link to Customers table
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)           -- Link to Movies table
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,  -- Unique ID for each payment
    rental_id INT,                              -- Rental ID from the Rentals table
    payment_amount DECIMAL(10, 2),              -- Payment amount
    payment_date DATE,                          -- Date when the payment was made
    FOREIGN KEY (rental_id) REFERENCES Rentals(rental_id)  -- Link to Rentals table
);
-- Insert sample data into the Customers table
INSERT INTO Customers (first_name, last_name, email, phone, address) 
VALUES 
('John', 'Doe', 'john.doe@example.com', '555-1234', '123 Elm St'),
('Jane', 'Smith', 'jane.smith@example.com', '555-5678', '456 Oak St'),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-8765', '789 Pine St');

-- Insert sample data into the Movies table
INSERT INTO Movies (title, genre, release_year, rental_price) 
VALUES 
('The Shawshank Redemption', 'Drama', 1994, 3.99),
('The Dark Knight', 'Action', 2008, 4.99),
('Inception', 'Sci-Fi', 2010, 3.49),
('Titanic', 'Romance', 1997, 2.99);

-- Insert sample data into the Rentals table
INSERT INTO Rentals (customer_id, movie_id, rental_date, return_date) 
VALUES 
(1, 1, '2024-12-20', '2024-12-27'),
(2, 2, '2024-12-22', '2024-12-29'),
(3, 3, '2024-12-23', '2024-12-30'),
(1, 4, '2024-12-24', '2024-12-31');

-- Insert sample data into the Payments table
INSERT INTO Payments (rental_id, payment_amount, payment_date) 
VALUES 
(1, 3.99, '2024-12-20'),
(2, 4.99, '2024-12-22'),
(3, 3.49, '2024-12-23'),
(4, 2.99, '2024-12-24');

-- Retrieve all customers from the Customers table
SELECT * FROM Customers;

-- Retrieve all movies from the Movies table
SELECT * FROM Movies;

-- Retrieve all rental details with customer names and movie titles
SELECT r.rental_id, c.first_name, c.last_name, m.title, r.rental_date, r.return_date
FROM Rentals r
JOIN Customers c ON r.customer_id = c.customer_id
JOIN Movies m ON r.movie_id = m.movie_id;

-- Retrieve all payment details along with rental IDs
SELECT p.payment_id, p.rental_id, p.payment_amount, p.payment_date
FROM Payments p;

-- Retrieve rental details for customer with customer_id = 1 (John Doe)
SELECT r.rental_id, c.first_name, c.last_name, m.title, r.rental_date, r.return_date
FROM Rentals r
JOIN Customers c ON r.customer_id = c.customer_id
JOIN Movies m ON r.movie_id = m.movie_id
WHERE c.customer_id = 1;

-- Retrieve movies of the 'Action' genre
SELECT * FROM Movies
WHERE genre = 'Action';

-- Retrieve all rentals sorted by return_date in descending order (most recent first)
SELECT r.rental_id, c.first_name, c.last_name, m.title, r.rental_date, r.return_date
FROM Rentals r
JOIN Customers c ON r.customer_id = c.customer_id
JOIN Movies m ON r.movie_id = m.movie_id
ORDER BY r.return_date DESC;

-- Retrieve all payments sorted by payment_amount in ascending order
SELECT * FROM Payments
ORDER BY payment_amount ASC;

-- Count the total number of rentals
SELECT COUNT(*) AS total_rentals FROM Rentals;

-- Calculate the total payment amount
SELECT SUM(payment_amount) AS total_payments FROM Payments;

-- Calculate the average payment amount
SELECT AVG(payment_amount) AS average_payment FROM Payments;

-- Find the minimum and maximum rental prices
SELECT MIN(rental_price) AS min_rental_price, MAX(rental_price) AS max_rental_price
FROM Movies;

-- Retrieve rental details along with customer names using INNER JOIN
SELECT r.rental_id, c.first_name, c.last_name, m.title, r.rental_date, r.return_date
FROM Rentals r
INNER JOIN Customers c ON r.customer_id = c.customer_id
INNER JOIN Movies m ON r.movie_id = m.movie_id;

-- Retrieve rental details along with payment information using LEFT JOIN
SELECT r.rental_id, c.first_name, c.last_name, m.title, r.rental_date, r.return_date, p.payment_amount
FROM Rentals r
LEFT JOIN Customers c ON r.customer_id = c.customer_id
LEFT JOIN Movies m ON r.movie_id = m.movie_id
LEFT JOIN Payments p ON r.rental_id = p.rental_id;

-- Retrieve payment details along with rental information using RIGHT JOIN
SELECT p.payment_id, r.rental_id, p.payment_amount, p.payment_date, c.first_name, c.last_name
FROM Payments p
RIGHT JOIN Rentals r ON p.rental_id = r.rental_id
RIGHT JOIN Customers c ON r.customer_id = c.customer_id;

-- Retrieve customer names and their total payment amount using a subquery in SELECT
SELECT c.first_name, c.last_name,
       (SELECT SUM(p.payment_amount)
        FROM Payments p
        JOIN Rentals r ON p.rental_id = r.rental_id
        WHERE r.customer_id = c.customer_id) AS total_payment
FROM Customers c;

-- Retrieve customers who made payments greater than the average payment amount
SELECT c.first_name, c.last_name
FROM Customers c
WHERE c.customer_id IN 
    (SELECT p.customer_id
     FROM Payments p
     GROUP BY p.customer_id
     HAVING SUM(p.payment_amount) > (SELECT AVG(payment_amount) FROM Payments));

-- Retrieve customers who made payments greater than the average payment amount
SELECT c.first_name, c.last_name
FROM Customers c
WHERE c.customer_id IN 
    (SELECT r.customer_id
     FROM Rentals r
     JOIN Payments p ON r.rental_id = p.rental_id
     GROUP BY r.customer_id
     HAVING SUM(p.payment_amount) > (SELECT AVG(payment_amount) FROM Payments));

-- Retrieve average payment amount for each movie using a subquery in FROM
SELECT m.title, subquery.avg_payment
FROM Movies m
JOIN 
    (SELECT r.movie_id, AVG(p.payment_amount) AS avg_payment
     FROM Rentals r
     JOIN Payments p ON r.rental_id = p.rental_id
     GROUP BY r.movie_id) AS subquery
ON m.movie_id = subquery.movie_id;

-- Retrieve the number of rentals made by each customer
SELECT c.first_name, c.last_name, COUNT(r.rental_id) AS num_rentals
FROM Customers c
JOIN Rentals r ON c.customer_id = r.customer_id
GROUP BY c.customer_id;

-- Retrieve customers who made payments greater than $100
SELECT c.first_name, c.last_name, SUM(p.payment_amount) AS total_payment
FROM Customers c
JOIN Rentals r ON c.customer_id = r.customer_id
JOIN Payments p ON r.rental_id = p.rental_id
GROUP BY c.customer_id
HAVING SUM(p.payment_amount) > 100;

-- Retrieve customers who have rented and those who haven't rented movies
SELECT c.first_name, c.last_name, 'Active' AS status
FROM Customers c
JOIN Rentals r ON c.customer_id = r.customer_id

UNION

SELECT c.first_name, c.last_name, 'Inactive' AS status
FROM Customers c
LEFT JOIN Rentals r ON c.customer_id = r.customer_id
WHERE r.customer_id IS NULL;

-- Retrieve customers with payments above and below average
SELECT c.first_name, c.last_name, SUM(p.payment_amount) AS total_payment, 'Above Average' AS payment_status
FROM Customers c
JOIN Rentals r ON c.customer_id = r.customer_id
JOIN Payments p ON r.rental_id = p.rental_id
GROUP BY c.customer_id
HAVING SUM(p.payment_amount) > (SELECT AVG(payment_amount) FROM Payments)

UNION ALL

SELECT c.first_name, c.last_name, SUM(p.payment_amount) AS total_payment, 'Below Average' AS payment_status
FROM Customers c
JOIN Rentals r ON c.customer_id = r.customer_id
JOIN Payments p ON r.rental_id = p.rental_id
GROUP BY c.customer_id
HAVING SUM(p.payment_amount) <= (SELECT AVG(payment_amount) FROM Payments);

-- Create an index on the last_name column in the Customers table
CREATE INDEX idx_last_name ON Customers(last_name);

-- Show indexes in the Customers table
SHOW INDEXES FROM Customers;

-- Use the index to find customers by last name
SELECT first_name, last_name 
FROM Customers 
WHERE last_name = 'Smith';

-- Generate a customer insights report
SELECT 
    c.first_name, 
    c.last_name,
    COUNT(r.rental_id) AS total_rentals,
    IFNULL(SUM(p.payment_amount), 0) AS total_payment,
    CASE 
        WHEN SUM(p.payment_amount) > (SELECT AVG(payment_amount) FROM Payments) THEN 'Above Average'
        WHEN SUM(p.payment_amount) <= (SELECT AVG(payment_amount) FROM Payments) THEN 'Below Average'
        ELSE 'No Payments'
    END AS payment_status
FROM Customers c
LEFT JOIN Rentals r ON c.customer_id = r.customer_id
LEFT JOIN Payments p ON r.rental_id = p.rental_id
GROUP BY c.customer_id
ORDER BY total_payment DESC;

