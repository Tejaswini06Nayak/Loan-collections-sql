-- Query 14. Faster payment search with an index
-- Question: How can a report find one day's payments quickly as the data grows?
-- Output wanted: The same payment list as before, found by reading far fewer rows.
-- Why: Daily reports often filter by date. An index keeps them fast, but each one slows new entries slightly.

-- Create a 10,000-row dummy table
CREATE TABLE collections_project.payments_big (
  payment_id INT PRIMARY KEY, loan_id INT, payment_date DATE, amount DECIMAL(10,2)
);

INSERT INTO collections_project.payments_big
SELECT n, 1001 + MOD(n, 10), DATE_ADD('2026-01-01', INTERVAL MOD(n, 365) DAY),
       500 + MOD(n * 37, 9500)
FROM (                                  -- 10 x 10 x 10 x 10 loans = 10,000 rows
  SELECT ROW_NUMBER() OVER (ORDER BY a.loan_id, b.loan_id, c.loan_id, d.loan_id) AS n
  FROM collections_project.loans a
  CROSS JOIN collections_project.loans b
  CROSS JOIN collections_project.loans c
  CROSS JOIN collections_project.loans d
) t;

-- Add the index and check the plan
CREATE INDEX idx_payment_date ON collections_project.payments_big (payment_date);

EXPLAIN                                 -- shows the plan, not the payments
SELECT payment_id, loan_id, amount
FROM collections_project.payments_big
WHERE payment_date = '2026-12-25';

-- Compare two ways to count December payments
SELECT
  SUM(DATE_FORMAT(payment_date, '%Y-%m') = '2026-12') AS using_function,
  SUM(payment_date >= '2026-12-01' AND payment_date < '2027-01-01') AS using_range
FROM collections_project.payments_big;

-- Output:
-- | using_function | using_range |
-- | 837 | 837 |

-- Common mistake: Using a function on the indexed column in WHERE. The database then has to read every row.
