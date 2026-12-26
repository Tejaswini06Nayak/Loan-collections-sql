-- Query 8. Recovery % by agent
-- Question: How much of the outstanding amount has each agent recovered?
-- Output wanted: One row per agent, with loans, outstanding, amount collected and recovery %.
-- Why: Outstanding, payments and agent names sit in three tables. A plain JOIN would drop unpaid loans and overstate recovery.

SELECT
  a.agent_name,
  a.team,
  COUNT(*) AS loans,
  SUM(l.outstanding) AS total_outstanding,
  SUM(COALESCE(p.paid, 0)) AS collected,       -- blank payment becomes 0
  ROUND(100 * SUM(COALESCE(p.paid, 0)) / SUM(l.outstanding), 1) AS recovery_pct
FROM collections_project.loans l
JOIN collections_project.agents a ON l.agent_id = a.agent_id
LEFT JOIN (                                    -- keep loans with no payment
  SELECT loan_id, SUM(amount) AS paid          -- total per loan FIRST
  FROM collections_project.payments
  GROUP BY loan_id
) p ON l.loan_id = p.loan_id
GROUP BY a.agent_id, a.agent_name, a.team
ORDER BY recovery_pct DESC;

-- Output:
-- | agent_name | team | loans | total_outstanding | collected | recovery_pct |
-- | Agent A | Telecalling | 3 | 63,000 | 28,000 | 44.4 |
-- | Agent C | Field | 2 | 1,32,000 | 22,000 | 16.7 |
-- | Agent B | Telecalling | 3 | 1,25,000 | 13,500 | 10.8 |
-- | Agent D | Field | 2 | 1,75,000 | 0 | 0.0 |

-- Common mistake: Joining payments directly. Loan 1001 has two payments, so its outstanding is counted twice and Agent A drops from 44.4% to 24.8%.
