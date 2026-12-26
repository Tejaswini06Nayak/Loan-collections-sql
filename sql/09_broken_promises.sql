-- Query 9. Broken promises to pay
-- Question: Which customers kept their promise to pay, and which did not?
-- Output wanted: One row per promise, with the promised date, first payment, days late and a clear status.
-- Why: Promises and payments are recorded separately, so only a date comparison shows whether a promise was kept.

SELECT
  cl.loan_id,
  cl.ptp_date,
  MIN(p.payment_date) AS first_payment,
  DATEDIFF(MIN(p.payment_date), cl.ptp_date) AS days_late,
  CASE
    WHEN MIN(p.payment_date) <= cl.ptp_date THEN 'Kept'
    WHEN MIN(p.payment_date) > cl.ptp_date THEN 'Paid late'
    WHEN cl.ptp_date >= CURDATE() THEN 'Open'  -- not due yet
    ELSE 'Not paid'
  END AS ptp_status
FROM collections_project.call_logs cl
LEFT JOIN collections_project.payments p
  ON p.loan_id = cl.loan_id
  AND p.payment_date >= cl.call_date           -- keep this in ON, not WHERE
WHERE cl.outcome = 'PTP'
GROUP BY cl.call_id, cl.loan_id, cl.ptp_date
ORDER BY cl.ptp_date;

-- Output:
-- | loan_id | ptp_date | first_payment | days_late | ptp_status |
-- | 1001 | 2026-11-05 | 2026-11-05 | 0 | Kept |
-- | 1003 | 2026-11-08 | NULL | NULL | Not paid |
-- | 1006 | 2026-11-09 | 2026-11-09 | 0 | Kept |
-- | 1004 | 2026-11-10 | 2026-11-14 | 4 | Paid late |
-- | 1008 | 2026-11-15 | 2026-11-15 | 0 | Kept |
-- | 1009 | 2026-12-04 | 2026-12-04 | 0 | Kept |
-- | 1002 | 2026-12-06 | 2026-12-06 | 0 | Kept |
-- | 1005 | 2026-12-10 | 2026-12-18 | 8 | Paid late |

-- Common mistake: Moving the payment date condition to WHERE. Loan 1003, which never paid, would disappear.
