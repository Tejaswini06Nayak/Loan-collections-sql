-- Query 6. Full account view
-- Question: Who is the customer, and which agent and team own each account?
-- Output wanted: One row per loan, with names in place of ID numbers.
-- Why: Names are stored once in their own tables to avoid repetition. JOIN brings them together for a report.

SELECT l.loan_id, c.customer_name, c.city, l.product,
       l.outstanding, l.dpd, a.agent_name, a.team
FROM collections_project.loans l        -- l, c and a are short names (aliases)
JOIN collections_project.customers c ON l.customer_id = c.customer_id
JOIN collections_project.agents a ON l.agent_id = a.agent_id
ORDER BY l.loan_id;

-- Output:
-- | loan_id | customer_name | city | product | outstanding | dpd | agent_name | team |
-- | 1001 | Customer 1 | Hyderabad | PL | 50,000 | 5 | Agent A | Telecalling |
-- | 1002 | Customer 2 | Pune | BNPL | 8,000 | 12 | Agent A | Telecalling |
-- | 1003 | Customer 3 | Hyderabad | PL | 75,000 | 35 | Agent B | Telecalling |
-- | 1004 | Customer 4 | Mumbai | Credit Card | 42,000 | 48 | Agent C | Field |
-- | 1005 | Customer 5 | Chennai | PL | 90,000 | 62 | Agent C | Field |
-- | 1006 | Customer 6 | Pune | BNPL | 5,000 | 8 | Agent A | Telecalling |
-- | 1007 | Customer 7 | Mumbai | Credit Card | 65,000 | 95 | Agent D | Field |
-- | 1008 | Customer 8 | Hyderabad | BNPL | 12,000 | 27 | Agent B | Telecalling |
-- | 1009 | Customer 9 | Chennai | PL | 38,000 | 33 | Agent B | Telecalling |
-- | 1010 | Customer 10 | Mumbai | PL | 1,10,000 | 71 | Agent D | Field |

-- Common mistake: Using customer_id without a table name gives an "ambiguous column" error, because two tables have it.
