-- Student Database SQL Solution
-- Demonstrates database creation, table creation, constraints, and CRUD operations.

CREATE DATABASE IF NOT EXISTS studentsdb;
USE studentsdb;

CREATE TABLE IF NOT EXISTS students (
    studentid INT AUTO_INCREMENT PRIMARY KEY,
    firstname VARCHAR(50) NOT NULL,
    lastname VARCHAR(50),
    birthdate DATE,
    gender VARCHAR(10)
);

-- Insert sample student records
INSERT INTO students (firstname, lastname, birthdate, gender)
VALUES
    ('Arun', 'Kumar', '2004-05-12', 'Male'),
    ('Priya', 'Ravi', '2005-02-18', 'Female'),
    ('Kavin', 'Raj', '2004-11-03', 'Male');

-- Retrieve all student records
SELECT * FROM students;

-- Retrieve selected columns
SELECT firstname, lastname FROM students;

-- Update a student's details (example: student with ID 1)
UPDATE students
SET gender = 'Male'
WHERE studentid = 1;

-- Delete a sample record (uncomment only when you want to delete it)
-- DELETE FROM students WHERE studentid = 3;
