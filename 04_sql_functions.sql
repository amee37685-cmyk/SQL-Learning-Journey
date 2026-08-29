-- ============================================
-- 04. Built-in SQL Functions
-- Aggregate, string, math, and conditional
-- functions, plus a COMMIT/ROLLBACK example.
-- ============================================

USE sql_practice_db;

-- ---- Aggregate functions ----
SELECT COUNT(*) FROM users WHERE gender = 'female';

SELECT MIN(salary) AS min_salary, MAX(salary) AS max_salary
FROM users
WHERE id BETWEEN 2 AND 9;

SELECT SUM(salary) AS sum_salary FROM users;
SELECT AVG(salary) AS avg_salary FROM users;
SELECT gender, AVG(salary) AS avg_salary FROM users GROUP BY gender;

-- ---- String functions ----
SELECT name, LENGTH(name) AS len_name FROM users;

SELECT
    id,
    gender,
    name,
    LOWER(name) AS lower_name,
    CONCAT(LOWER(name), '5766') AS username,
    YEAR(date_of_birth) AS birth_year,
    LENGTH(name) AS len_name
FROM users;

-- ---- Mathematical functions ----
SELECT
    salary,
    ROUND(salary) AS rounded,
    FLOOR(salary) AS floored,
    CEIL(salary) AS ceilinged
FROM users;

-- Find even/odd IDs using the remainder
SELECT id, MOD(id, 2) AS remainder FROM users;

-- ---- Conditional functions ----
SELECT name, gender, IF(gender = 'female', 'Yes', 'No') AS is_female
FROM users;

-- ---- Transaction control (COMMIT / ROLLBACK) ----
-- With autocommit = 0, changes stay pending until COMMIT or ROLLBACK.
SET autocommit = 0;
DELETE FROM users WHERE id = 5;
ROLLBACK;
SELECT * FROM users;
