-- ============================================
-- 08. UNION, JOIN, Indexes, Subqueries,
--     GROUP BY / HAVING - Reference Queries
-- ============================================

USE `2nd_sql_db`;

-- ---- UNION: combine employees and admins under one "role" column ----
SELECT name, email, 'user' AS role FROM employee
UNION
SELECT name, email, 'admin' AS role FROM company_db.admin_user;

-- ---- INNER JOIN: match employees to their addresses ----
SELECT employee.name, addresses.city
FROM employee
INNER JOIN addresses ON employee.id = addresses.user_id;

-- ---- RIGHT JOIN: same match, keeping all addresses ----
SELECT employee.name, addresses.city, addresses.state, addresses.id AS address_id
FROM employee
RIGHT JOIN addresses ON employee.id = addresses.user_id;

-- ---- Indexes ----
SHOW INDEXES FROM employee;

CREATE INDEX idx_gender ON employee(gender);
SELECT * FROM employee WHERE gender = 'FEMALE' AND salary > 60000;

-- ---- Subqueries ----
SELECT AVG(salary) FROM employee;

SELECT id, name, salary FROM employee
WHERE salary > (SELECT AVG(salary) FROM employee);

-- ---- GROUP BY / HAVING ----
SELECT gender, AVG(salary) AS average_salary, COUNT(*) AS total
FROM employee
GROUP BY gender WITH ROLLUP
HAVING AVG(salary) > 60000;

-- Requires referred_by_id column added in 07_self_join_referrals.sql
SELECT referred_by_id, COUNT(*) AS total_referred
FROM employee
WHERE referred_by_id IS NOT NULL
GROUP BY referred_by_id
HAVING COUNT(*) > 1;
