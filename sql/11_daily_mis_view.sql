-- Query 11. Reusable daily MIS view
-- Question: How can the team get the daily recovery position without rewriting the full query?
-- Output wanted: One saved view with a row per loan, and a short query giving recovery % by DPD bucket.
-- Why: The joins, buckets and payment logic are written once. Every report built on the view uses the same definitions.

-- Create the view once
CREATE OR REPLACE VIEW collections_project.vw_daily_mis AS
SELECT
  l.loan_id, c.customer_name, a.agent_name, a.team,
  l.product, l.dpd,
  CASE
    WHEN l.dpd <= 30 THEN '0-30'
    WHEN l.dpd <= 60 THEN '31-60'
    WHEN l.dpd <= 90 THEN '61-90'
    ELSE '90+'
  END AS dpd_bucket,
  l.outstanding,
  COALESCE(p.paid, 0) AS collected,
  l.outstanding - COALESCE(p.paid, 0) AS balance,
  p.last_payment
FROM collections_project.loans l
JOIN collections_project.customers c ON l.customer_id = c.customer_id
JOIN collections_project.agents a ON l.agent_id = a.agent_id
LEFT JOIN (                             -- payment total per loan, as in Query 8
  SELECT loan_id, SUM(amount) AS paid, MAX(payment_date) AS last_payment
  FROM collections_project.payments
  GROUP BY loan_id
) p ON l.loan_id = p.loan_id;

-- Run the daily report
SELECT
  dpd_bucket,
  COUNT(*) AS loans,
  SUM(outstanding) AS total_outstanding,
  SUM(collected) AS total_collected,
  ROUND(100 * SUM(collected) / SUM(outstanding), 1) AS recovery_pct
FROM collections_project.vw_daily_mis   -- no joins needed here
GROUP BY dpd_bucket
ORDER BY MIN(dpd);

-- Output:
-- | dpd_bucket | loans | total_outstanding | total_collected | recovery_pct |
-- | 0-30 | 4 | 75,000 | 32,000 | 42.7 |
-- | 31-60 | 3 | 1,55,000 | 16,500 | 10.6 |
-- | 61-90 | 2 | 2,00,000 | 15,000 | 7.5 |
-- | 90+ | 1 | 65,000 | 0 | 0.0 |

-- Common mistake: Expecting a view to store a copy of the data. It shows live data, so it is not a record of a past day.
