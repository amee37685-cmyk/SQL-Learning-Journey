-- ============================================
-- 06. Foreign Keys - Employee & Addresses
-- One-to-many relationship: each address links
-- back to an employee via a FOREIGN KEY.
-- ============================================

-- Database names starting with a digit must be
-- wrapped in backticks in MySQL.
CREATE DATABASE IF NOT EXISTS `2nd_sql_db`;
USE `2nd_sql_db`;

DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS employee;

CREATE TABLE employee (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('MALE', 'FEMALE', 'OTHER'),
    date_of_birth DATE,
    salary DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO employee (name, email, gender, date_of_birth, salary)
VALUES
('Aiman Khan', 'aiman.employee@gmail.com', 'FEMALE', '2005-06-28', 75000.00),
('Haider Ali', 'haider.employee@gmail.com', 'MALE', '2003-04-15', 85000.00),
('Rubab Ahmed', 'rubab.employee@gmail.com', 'FEMALE', '2004-09-22', 65000.00),
('Mustafa Raza', 'mustafa.employee@gmail.com', 'MALE', '2002-11-10', 95000.00),
('Sara Malik', 'sara.employee@gmail.com', 'FEMALE', '2001-03-18', 120000.00),
('Usman Tariq', 'usman.employee@gmail.com', 'MALE', '1999-07-25', 110000.00),
('Hina Shah', 'hina.employee@gmail.com', 'FEMALE', '2000-12-05', 70000.00),
('Hamza Khan', 'hamza.employee@gmail.com', 'MALE', '2003-08-14', 90000.00),
('Maham Iqbal', 'maham.employee@gmail.com', 'FEMALE', '2005-01-30', 60000.00),
('Ali Hassan', 'ali.employee@gmail.com', 'MALE', '1998-05-20', 150000.00),
('Zoya Ahmed', 'zoya.employee@gmail.com', 'FEMALE', '2002-10-12', 80000.00),
('Bilal Aslam', 'bilal.employee@gmail.com', 'MALE', '2001-06-08', 105000.00),
('Noor Fatima', 'noor.employee@gmail.com', 'FEMALE', '2004-02-17', 72000.00),
('Danish Sheikh', 'danish.employee@gmail.com', 'MALE', '1997-09-28', 135000.00),
('Alex Morgan', 'alex.employee@gmail.com', 'OTHER', '2000-11-03', 88000.00);

SELECT * FROM employee;

CREATE TABLE addresses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    street VARCHAR(250),
    city VARCHAR(100),
    state VARCHAR(100),
    pin_code VARCHAR(20),
    CONSTRAINT fk_user
        FOREIGN KEY (user_id)
        REFERENCES employee(id)
        ON DELETE CASCADE
);

-- user_id values are intentionally shuffled so they don't line
-- up 1:1 with employee.id - a JOIN is needed to match each
-- address to its employee (see 08_joins_and_sets.sql).
INSERT INTO addresses (user_id, street, city, state, pin_code)
VALUES
(5,  'Street 12, House 45', 'Lahore', 'Punjab', '54000'),
(2,  'Street 8, House 21', 'Karachi', 'Sindh', '75000'),
(11, 'Street 15, House 33', 'Islamabad', 'ICT', '44000'),
(9,  'Main Road, House 78', 'Rawalpindi', 'Punjab', '46000'),
(1,  'Model Town, House 19', 'Lahore', 'Punjab', '54700'),
(14, 'University Road, House 56', 'Peshawar', 'Khyber Pakhtunkhwa', '25000'),
(3,  'Gulshan Block 4, House 12', 'Karachi', 'Sindh', '75300'),
(12, 'Saddar Road, House 90', 'Rawalpindi', 'Punjab', '46000'),
(7,  'F-8 Street 10, House 25', 'Islamabad', 'ICT', '44000'),
(4,  'Johar Town, House 44', 'Lahore', 'Punjab', '54782'),
(15, 'DHA Phase 5, House 17', 'Karachi', 'Sindh', '75500'),
(6,  'Satellite Town, House 31', 'Gujranwala', 'Punjab', '52250'),
(10, 'Cantt Road, House 63', 'Multan', 'Punjab', '60000'),
(8,  'University Town, House 28', 'Peshawar', 'Khyber Pakhtunkhwa', '25120'),
(13, 'G-10 Street 5, House 72', 'Islamabad', 'ICT', '44010');

SELECT * FROM addresses;
