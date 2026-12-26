-- Query 12. Overdue list on demand (stored procedure)
-- Question: How can anyone pull the overdue list for any DPD limit without editing the SQL?
-- Output wanted: The overdue list, where the user supplies only the DPD limit.
-- Why: One procedure replaces a separate query for each DPD limit, and the logic stays the same for everyone.
-- Needs standard MySQL (not TiDB Cloud). Run this file before Query 13.

CREATE DATABASE IF NOT EXISTS sql_practice;
USE sql_practice;

CREATE TABLE loans (loan_id INT PRIMARY KEY, product VARCHAR(20), outstanding DECIMAL(10,2), dpd INT);
CREATE TABLE payments (payment_id INT AUTO_INCREMENT PRIMARY KEY, loan_id INT, payment_date DATE, amount DECIMAL(10,2));
CREATE TABLE payment_audit (audit_id INT AUTO_INCREMENT PRIMARY KEY, loan_id INT, amount DECIMAL(10,2), logged_at DATETIME);

INSERT INTO loans VALUES
(1001,'PL',50000,5),(1002,'BNPL',8000,12),(1003,'PL',75000,35),
(1004,'Credit Card',42000,48),(1005,'PL',90000,62),(1006,'BNPL',5000,8),
(1007,'Credit Card',65000,95),(1008,'BNPL',12000,27),(1009,'PL',38000,33),
(1010,'PL',110000,71);

CREATE PROCEDURE overdue_loans(IN min_dpd INT)  -- min_dpd is the input
SELECT loan_id, product, outstanding, dpd
FROM loans
WHERE dpd > min_dpd
ORDER BY dpd DESC;

-- Run it
CALL overdue_loans(60);                 -- change 60 to any DPD limit

-- Output:
-- | loan_id | product | outstanding | dpd |
-- | 1007 | Credit Card | 65,000 | 95 |
-- | 1010 | PL | 1,10,000 | 71 |
-- | 1005 | PL | 90,000 | 62 |

-- Common mistake: Running it in TiDB Cloud, which does not support procedures. Use standard MySQL or OneCompiler.
