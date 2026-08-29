-- ============================================
-- 03. UPDATE, DELETE & Constraints
-- Continues working with the "users" table
-- created in earlier scripts.
-- ============================================

USE sql_practice_db;

-- ---- UPDATE examples ----

UPDATE users SET salary = 40000 WHERE id = 1;
SELECT * FROM users;

UPDATE users SET name = 'Aiman Tahir' WHERE email = 'aiman@gmail.com';
SELECT * FROM users;

UPDATE users SET salary = salary + 1000
WHERE salary < 60000;
SELECT * FROM users;

-- ---- DELETE example ----

DELETE FROM users WHERE id = 1 AND salary < 60000;
SELECT * FROM users;

-- ---- Adding constraints via ALTER TABLE ----

ALTER TABLE users ADD CONSTRAINT unique_email UNIQUE (email);
SELECT * FROM users;

ALTER TABLE users ADD CONSTRAINT chk_dob CHECK (date_of_birth > '2000-09-12');
SELECT * FROM users;

-- Note: requires an "is_active" column to exist first.
-- ALTER TABLE users
-- ALTER COLUMN is_active SET DEFAULT TRUE;
-- SELECT * FROM users;
