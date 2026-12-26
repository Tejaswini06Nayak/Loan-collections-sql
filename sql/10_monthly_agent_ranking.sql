-- Query 10. Monthly agent ranking
-- Question: Who collected the most each month, and how did each agent change from the month before?
-- Output wanted: One row per agent per month, with amount collected, rank and change from the previous month.
-- Why: Window functions compare rows without merging them, so every agent stays visible. The CTE keeps the totals separate from the ranking.

WITH monthly AS (                       -- step 1: monthly total per agent
  SELECT
    DATE_FORMAT(p.payment_date, '%Y-%m') AS pay_month,
    a.agent_name,
    SUM(p.amount) AS collected
  FROM collections_project.payments p
  JOIN collections_project.loans l ON p.loan_id = l.loan_id
  JOIN collections_project.agents a ON l.agent_id = a.agent_id
  GROUP BY pay_month, a.agent_id, a.agent_name
)
SELECT                                  -- step 2: rank and compare
  pay_month,
  agent_name,
  collected,
  RANK() OVER (PARTITION BY pay_month ORDER BY collected DESC) AS month_rank,
  collected - LAG(collected) OVER
    (PARTITION BY agent_name ORDER BY pay_month) AS change_vs_last
FROM monthly
ORDER BY pay_month, month_rank;

-- Output:
-- | pay_month | agent_name | collected | month_rank | change_vs_last |
-- | 2026-11 | Agent A | 15,000 | 1 | NULL |
-- | 2026-11 | Agent C | 7,000 | 2 | NULL |
-- | 2026-11 | Agent B | 4,000 | 3 | NULL |
-- | 2026-12 | Agent C | 15,000 | 1 | 8,000 |
-- | 2026-12 | Agent A | 13,000 | 2 | −2,000 |
-- | 2026-12 | Agent B | 9,500 | 3 | 5,500 |

-- Common mistake: Writing WHERE month_rank = 1 in the same query. WHERE runs before ranking, so filter in a second step.
