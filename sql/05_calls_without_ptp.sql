-- Query 5. Calls without a promise to pay
-- Question: Which calls ended without a promise to pay (PTP)?
-- Output wanted: A list of calls with no promised date, showing the loan and the outcome.
-- Why: Missing information is often what needs action. Here it shows calls that may need another attempt.

SELECT call_id, loan_id, outcome
FROM collections_project.call_logs
WHERE ptp_date IS NULL;                 -- blank date = no promise

-- Output:
-- | call_id | loan_id | outcome |
-- | 2 | 1002 | No Answer |
-- | 5 | 1005 | Refused |
-- | 7 | 1007 | No Answer |
-- | 10 | 1010 | Refused |

-- Common mistake: Writing ptp_date = NULL. It returns no rows, because an unknown value never equals anything.
