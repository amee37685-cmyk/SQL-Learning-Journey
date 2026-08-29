-- ============================================
-- 07. Self Join - Employee Referrals
-- Adds a self-referencing "referred_by_id" column
-- to track which employee referred another, then
-- joins the table to itself.
-- ============================================

USE `2nd_sql_db`;

ALTER TABLE employee ADD COLUMN referred_by_id INT;

UPDATE employee SET referred_by_id = 1 WHERE id IN (2, 4, 6, 7, 12, 14, 15);
UPDATE employee SET referred_by_id = 2 WHERE id IN (1, 3, 11, 5);

SELECT
    a.id,
    a.name AS user_name,
    b.name AS referred_by
FROM employee a
LEFT JOIN employee b
    ON a.referred_by_id = b.id;
