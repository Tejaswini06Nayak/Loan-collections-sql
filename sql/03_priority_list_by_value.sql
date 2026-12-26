-- Query 3. Priority list by value
-- Question: Which PL and Credit Card accounts at 31 to 90 DPD have the most money at stake?
-- Output wanted: A shortlist of two products and one DPD range, with the largest amounts first.
-- Why: IN and BETWEEN replace several separate conditions, so the rule is easier to read and change.

SELECT loan_id, product, outstanding, dpd
FROM collections_project.loans
WHERE product IN ('PL', 'Credit Card')  -- either product
  AND dpd BETWEEN 31 AND 90             -- includes 31 and 90
ORDER BY outstanding DESC;

-- Output:
-- | loan_id | product | outstanding | dpd |
-- | 1010 | PL | 1,10,000 | 71 |
-- | 1005 | PL | 90,000 | 62 |
-- | 1003 | PL | 75,000 | 35 |
-- | 1004 | Credit Card | 42,000 | 48 |
-- | 1009 | PL | 38,000 | 33 |

-- Common mistake: Forgetting that BETWEEN includes both ends can put a loan in two buckets.
