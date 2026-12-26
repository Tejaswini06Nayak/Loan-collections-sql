-- Query 13. Automatic payment log (trigger)
-- Question: How can every new payment be logged without anyone having to remember?
-- Output wanted: One log row for each new payment, with the loan, amount and time of entry.
-- Why: The log does not depend on people, so it supports audits and dispute checks.
-- Needs standard MySQL (not TiDB Cloud). Run Query 12 first: it creates these tables.

USE sql_practice;

-- Create the trigger
CREATE TRIGGER log_payment
AFTER INSERT ON payments                -- runs after each new payment
FOR EACH ROW
INSERT INTO payment_audit (loan_id, amount, logged_at)
VALUES (NEW.loan_id, NEW.amount, NOW());  -- NEW = the row just added

-- Test it
INSERT INTO payments (loan_id, payment_date, amount)
VALUES (1003, '2026-12-25', 5000);

SELECT audit_id, loan_id, amount FROM payment_audit;

-- Output:
-- | audit_id | loan_id | amount |
-- | 1 | 1003 | 5,000 |

-- Common mistake: Leaving triggers undocumented. They run silently, so others may not know why data is changing.
