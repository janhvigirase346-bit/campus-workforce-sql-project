-- PROJECT 2: ORGANISATION DIRECTORY - DEPARTMENTS & STAFF
-- MySQL 8+ | Fictional sample records

CREATE DATABASE IF NOT EXISTS organisation_directory;
USE organisation_directory;

CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(80) NOT NULL UNIQUE,
    office_location VARCHAR(60) NOT NULL
);

CREATE TABLE IF NOT EXISTS staff (
    staff_id INT PRIMARY KEY,
    staff_name VARCHAR(100) NOT NULL,
    job_title VARCHAR(80) NOT NULL,
    monthly_pay DECIMAL(10,2) NOT NULL,
    department_id INT,
    CONSTRAINT chk_monthly_pay CHECK (monthly_pay >= 0),
    CONSTRAINT fk_staff_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

INSERT INTO departments (department_id, department_name, office_location)
VALUES
    (10, 'Technology Services', 'Block A'),
    (20, 'People Operations', 'Block B'),
    (30, 'Finance', 'Block C'),
    (40, 'Research and Innovation', 'Block D');

-- Department 40 intentionally has no staff for the LEFT JOIN example.
INSERT INTO staff
    (staff_id, staff_name, job_title, monthly_pay, department_id)
VALUES
    (501, 'Anaya Rao', 'Database Analyst', 52000.00, 10),
    (502, 'Ishaan Verma', 'Software Engineer', 61000.00, 10),
    (503, 'Sana Khan', 'HR Executive', 43000.00, 20),
    (504, 'Arjun Nair', 'Accountant', 47000.00, 30),
    (505, 'Meera Joshi', 'Finance Associate', 45500.00, 30);

-- 1. Display all departments
SELECT * FROM departments;

-- 2. Display all staff
SELECT * FROM staff;

-- 3. INNER JOIN: only staff with a matching department
SELECT s.staff_id, s.staff_name, s.job_title, d.department_name
FROM staff AS s
INNER JOIN departments AS d
    ON s.department_id = d.department_id;

-- 4. LEFT JOIN: include departments even when no staff are assigned
SELECT d.department_name, d.office_location, s.staff_name, s.job_title
FROM departments AS d
LEFT JOIN staff AS s
    ON d.department_id = s.department_id
ORDER BY d.department_id;

-- 5. Department-wise staff count and average monthly pay
SELECT d.department_name,
       COUNT(s.staff_id) AS staff_count,
       ROUND(AVG(s.monthly_pay), 2) AS average_monthly_pay
FROM departments AS d
LEFT JOIN staff AS s
    ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id;

-- 6. Staff whose monthly pay is at least 50000
SELECT staff_name, job_title, monthly_pay
FROM staff
WHERE monthly_pay >= 50000
ORDER BY monthly_pay DESC;
