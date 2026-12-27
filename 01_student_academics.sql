-- PROJECT 1: CAMPUS RECORDS - LEARNER ACADEMIC RESULTS
-- MySQL 8+ | Fictional sample records

CREATE DATABASE IF NOT EXISTS campus_records;
USE campus_records;

CREATE TABLE IF NOT EXISTS learner_results (
    learner_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    contact_no VARCHAR(15),
    programme VARCHAR(80) NOT NULL,
    semester TINYINT NOT NULL,
    city VARCHAR(60),
    score DECIMAL(5,2) NOT NULL,
    CONSTRAINT chk_semester CHECK (semester BETWEEN 1 AND 8),
    CONSTRAINT chk_score CHECK (score BETWEEN 0 AND 100)
);

INSERT INTO learner_results
    (learner_id, full_name, contact_no, programme, semester, city, score)
VALUES
    (2101, 'Aditi Kulkarni', '9876501201', 'Information Technology', 4, 'Nashik', 86.50),
    (2102, 'Neel Joshi', '9876501202', 'Computer Engineering', 3, 'Pune', 78.00),
    (2103, 'Mira Deshpande', '9876501203', 'Artificial Intelligence', 4, 'Mumbai', 91.25),
    (2104, 'Kabir Shah', '9876501204', 'Information Technology', 2, 'Nashik', 68.75),
    (2105, 'Riya Patil', '9876501205', 'Computer Engineering', 4, 'Kolhapur', 82.00),
    (2106, 'Dev Mehta', '9876501206', 'Artificial Intelligence', 3, 'Pune', 74.50);

-- 1. Display every learner record
SELECT * FROM learner_results;

-- 2. Display selected columns
SELECT learner_id, full_name, programme, score
FROM learner_results;

-- 3. Filter learners scoring at least 75
SELECT full_name, programme, score
FROM learner_results
WHERE score >= 75;

-- 4. Sort scores from highest to lowest
SELECT full_name, score
FROM learner_results
ORDER BY score DESC;

-- 5. Overall count, average and highest score
SELECT COUNT(*) AS learner_count,
       ROUND(AVG(score), 2) AS average_score,
       MAX(score) AS highest_score
FROM learner_results;

-- 6. Programme-wise count and average score
SELECT programme,
       COUNT(*) AS learners,
       ROUND(AVG(score), 2) AS average_score
FROM learner_results
GROUP BY programme
ORDER BY average_score DESC;

-- 7. Programmes whose average score is above 80
SELECT programme, ROUND(AVG(score), 2) AS average_score
FROM learner_results
GROUP BY programme
HAVING AVG(score) > 80;
