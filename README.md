# SQL Learning Journey

A collection of MySQL scripts covering core SQL concepts: table creation,
`ALTER TABLE` operations, `UPDATE`/`DELETE`, built-in functions, foreign keys,
self joins, `UNION`, and `GROUP BY`/`HAVING`.

## How this repo is organized

Each file is numbered in the order it should be run. Run them top to bottom
in MySQL Workbench (or via the `mysql` CLI) to rebuild everything from scratch.

| File | What it covers |
|---|---|
| `01_users_table.sql` | Basic `CREATE TABLE` with common column types and constraints |
| `02_alter_table_operations.sql` | `RENAME TABLE`, `ADD`/`DROP COLUMN`, `MODIFY COLUMN` |
| `03_update_delete_constraints.sql` | `UPDATE`, `DELETE`, and adding `UNIQUE`/`CHECK` constraints |
| `04_sql_functions.sql` | Aggregate, string, math, and conditional functions + `COMMIT`/`ROLLBACK` |
| `05_admin_user_table.sql` | A second table (`admin_user`) used later for `UNION` examples |
| `06_foreign_keys_employee_addresses.sql` | One-to-many relationship with a `FOREIGN KEY` |
| `07_self_join_referrals.sql` | Self join to model an employee-referral relationship |
| `08_joins_and_sets.sql` | `UNION`, `INNER`/`RIGHT JOIN`, indexes, subqueries, `GROUP BY`/`HAVING` |

Files `01`–`04` use the `sql_practice_db` database. Files `05`–`08` use
`company_db` and `2nd_sql_db` to demonstrate cross-database queries.

## Notes

- All scripts are idempotent where possible (`CREATE DATABASE IF NOT EXISTS`,
  `DROP TABLE IF EXISTS`) so they can be re-run safely.
- Original working queries were kept; unused/duplicate draft queries that
  were only commented out for testing purposes in MySQL Workbench were
  removed to keep the history clean and readable.
