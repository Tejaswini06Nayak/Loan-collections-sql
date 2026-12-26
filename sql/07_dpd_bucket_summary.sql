-- Query 7. DPD bucket summary
-- Question: How is the outstanding amount spread across DPD buckets?
-- Output wanted: One row per bucket, with loans, total outstanding and share of the portfolio.
-- Why: The table stores exact DPD, not buckets. This gives management a summary instead of a long loan list.

SELECT
  CASE                                  -- first matching line wins
    WHEN dpd <= 30 THEN '0-30'
    WHEN dpd <= 60 THEN '31-60'
    WHEN dpd <= 90 THEN '61-90'
    ELSE '90+'
  END AS dpd_bucket,
  COUNT(*) AS loans,
  SUM(outstanding) AS total_outstanding,
  ROUND(100 * SUM(outstanding) /        -- bucket total / portfolio total
    (SELECT SUM(outstanding) FROM collections_project.loans), 1) AS pct_of_total
FROM collections_project.loans
GROUP BY dpd_bucket                     -- one row per bucket
ORDER BY MIN(dpd);                      -- sort by DPD, not by name

-- Output:
-- | dpd_bucket | loans | total_outstanding | pct_of_total |
-- | 0-30 | 4 | 75,000 | 15.2 |
-- | 31-60 | 3 | 1,55,000 | 31.3 |
-- | 61-90 | 2 | 2,00,000 | 40.4 |
-- | 90+ | 1 | 65,000 | 13.1 |

-- Common mistake: Using WHERE to filter totals. Use HAVING, for example HAVING SUM(outstanding) > 100000 keeps 2 buckets.
