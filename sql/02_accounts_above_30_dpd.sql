-- Query 2. Accounts above 30 DPD
-- Question: Which accounts are most overdue?
-- Output wanted: Only the loans above 30 DPD, with the most overdue at the top.
-- Why: Filtering and sorting turn the full loan list into a follow-up list the team can work from top to bottom.

SELECT loan_id, product, outstanding, dpd
FROM collections_project.loans
WHERE dpd > 30                          -- keep overdue loans only
ORDER BY dpd DESC;                      -- highest DPD first

-- Output:
-- | loan_id | product | outstanding | dpd |
-- | 1007 | Credit Card | 65,000 | 95 |
-- | 1010 | PL | 1,10,000 | 71 |
-- | 1005 | PL | 90,000 | 62 |
-- | 1004 | Credit Card | 42,000 | 48 |
-- | 1003 | PL | 75,000 | 35 |
-- | 1009 | PL | 38,000 | 33 |

-- Common mistake: "Above 30" is dpd > 30. Using >= would also include loans at exactly 30.
