-- Query 1. Loan snapshot
-- Question: What is the DPD position of every loan?
-- Output wanted: One row per loan, showing only the loan number, product and DPD.
-- Why: A short list is easier to read than the full table, and it avoids sharing columns nobody asked for.

SELECT loan_id, product, dpd            -- only the columns we need
FROM collections_project.loans;

-- Output:
-- | loan_id | product | dpd |
-- | 1001 | PL | 5 |
-- | 1002 | BNPL | 12 |
-- | 1003 | PL | 35 |
-- | 1004 | Credit Card | 48 |
-- | 1005 | PL | 62 |
-- | 1006 | BNPL | 8 |
-- | 1007 | Credit Card | 95 |
-- | 1008 | BNPL | 27 |
-- | 1009 | PL | 33 |
-- | 1010 | PL | 71 |

-- Common mistake: Putting a comma after the last column gives an error.
