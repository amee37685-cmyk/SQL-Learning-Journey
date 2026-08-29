-- ============================================
-- 05. Admin Users Table
-- Creates and seeds an "admin_user" table used
-- later for UNION / role-comparison examples.
-- ============================================

CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

DROP TABLE IF EXISTS admin_user;

CREATE TABLE admin_user (
    id INT PRIMARY KEY,
    name VARCHAR(300),
    email VARCHAR(100),
    gender ENUM('male', 'female', 'other'),
    date_of_birth DATE,
    salary INT
);

INSERT INTO admin_user (id, name, email, gender, date_of_birth, salary)
VALUES
(101, 'Ayesha Khan', 'ayesha@gmail.com', 'female', '2002-05-14', 75000),
(102, 'Bilal Ahmed', 'bilal@gmail.com', 'male', '1999-11-20', 90000),
(103, 'Sana Malik', 'sana@gmail.com', 'female', '2001-03-08', 65000),
(104, 'Hamza Raza', 'hamza@gmail.com', 'male', '1998-07-25', 120000),
(105, 'Zainab Ali', 'zainab@gmail.com', 'female', '2003-12-10', 58000);

SELECT * FROM admin_user;
