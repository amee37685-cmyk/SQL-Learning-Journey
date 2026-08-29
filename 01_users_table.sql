-- ============================================
-- 01. CREATE TABLE - Basic Example
-- Creates a simple "users" table to practice
-- fundamental column types and constraints.
-- ============================================

CREATE DATABASE IF NOT EXISTS sql_practice_db;
USE sql_practice_db;

DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(40) UNIQUE NOT NULL,
    gender ENUM('MALE', 'FEMALE', 'OTHER'),
    date_of_birth DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM users;
