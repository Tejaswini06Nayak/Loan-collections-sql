-- Query 4. Filtering on several conditions correctly
-- Question: Which PL or BNPL loans are above 30 DPD?
-- Output wanted: Only PL or BNPL loans above 30 DPD, with no early-stage loans mixed in.
-- Why: SQL applies AND before OR. Brackets make it follow the business rule instead.

SELECT loan_id, product, dpd
FROM collections_project.loans
WHERE (product = 'PL' OR product = 'BNPL')  -- brackets: check product first
  AND dpd > 30;                             -- then apply DPD to both

-- Output:
-- | loan_id | product | dpd |
-- | 1003 | PL | 35 |
-- | 1005 | PL | 62 |
-- | 1009 | PL | 33 |
-- | 1010 | PL | 71 |

-- Common mistake: Mixing AND and OR without brackets. The query still runs, so the wrong answer is easy to miss.
