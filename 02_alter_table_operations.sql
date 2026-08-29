-- ============================================
-- 02. ALTER TABLE - Modify Structure & Rename
-- Recreates "users" with a salary column, then
-- demonstrates RENAME TABLE, ADD/DROP COLUMN,
-- and MODIFY COLUMN.
-- ============================================

USE sql_practice_db;

DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS programmers;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(40) UNIQUE NOT NULL DEFAULT 'amee@gmail.com',
    gender ENUM('MALE', 'FEMALE', 'OTHER'),
    date_of_birth DATE,
    salary DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM users;

-- Rename the table from "users" to "programmers"
RENAME TABLE users TO programmers;
SELECT * FROM programmers;

-- Add a new column
ALTER TABLE programmers ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
SELECT * FROM programmers;

-- Drop the column again
ALTER TABLE programmers DROP COLUMN is_active;
SELECT * FROM programmers;

-- Modify an existing column's type
ALTER TABLE programmers MODIFY COLUMN name VARCHAR(120);
SELECT * FROM programmers;

-- Modify a column and reposition it
ALTER TABLE programmers
    MODIFY COLUMN gender ENUM('male', 'female', 'other')
    AFTER name;
SELECT * FROM programmers;

-- Insert a sample row
INSERT INTO programmers (id, name, gender, email, date_of_birth, salary)
VALUES (1, 'Aiman', 'female', 'amee@gmail.com', '2005-06-28', DEFAULT);

SELECT * FROM programmers;
