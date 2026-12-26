# Loan collections analysis in SQL

14 SQL queries that answer everyday loan collections questions: which accounts to work first, how much has been recovered, who kept their promise to pay, and how to report it daily.

**All data is dummy data.** No real customer, client or loan information is used.

## Key results

- 6 of 10 loans are above 30 DPD (days past due) and hold 85% of the outstanding amount.
- Overall recovery is 12.8%, falling from 42.7% in the 0-30 DPD bucket to 0% above 90 DPD.
- 5 of 8 promises to pay (PTP) were kept. Two were paid late and one has not been paid.

The full explanation, with every output, is in [the project PDF](docs/loan-collections-analysis.pdf).

## Database

| Table | What it holds | Rows |
| --- | --- | --- |
| `customers` | Customer name and city | 10 |
| `agents` | Agent name and team | 4 |
| `loans` | Product, outstanding, DPD, customer and agent | 10 |
| `call_logs` | Call date, outcome and promised payment date | 12 |
| `payments` | Payment date and amount | 8 |

## Queries

| No. | Query | Business question | SQL used |
| --- | --- | --- | --- |
| 1 | [Loan snapshot](sql/01_loan_snapshot.sql) | What is the DPD position of every loan? | `SELECT`, `FROM` |
| 2 | [Accounts above 30 DPD](sql/02_accounts_above_30_dpd.sql) | Which accounts are most overdue? | `WHERE`, `ORDER BY ... DESC` |
| 3 | [Priority list by value](sql/03_priority_list_by_value.sql) | Which PL and Credit Card accounts at 31 to 90 DPD have the most money at stake? | `IN`, `BETWEEN`, `AND` |
| 4 | [Filtering on several conditions correctly](sql/04_multiple_conditions.sql) | Which PL or BNPL loans are above 30 DPD? | `OR`, `( )` |
| 5 | [Calls without a promise to pay](sql/05_calls_without_ptp.sql) | Which calls ended without a promise to pay (PTP)? | `IS NULL` |
| 6 | [Full account view](sql/06_full_account_view.sql) | Who is the customer, and which agent and team own each account? | `JOIN ... ON`, `Alias (l, c, a)` |
| 7 | [DPD bucket summary](sql/07_dpd_bucket_summary.sql) | How is the outstanding amount spread across DPD buckets? | `CASE WHEN`, `GROUP BY`, `COUNT, SUM, MIN`, `HAVING`, `ROUND`, `Subquery` |
| 8 | [Recovery % by agent](sql/08_recovery_by_agent.sql) | How much of the outstanding amount has each agent recovered? | `LEFT JOIN`, `COALESCE` |
| 9 | [Broken promises to pay](sql/09_broken_promises.sql) | Which customers kept their promise to pay, and which did not? | `DATEDIFF`, `CURDATE`, `MIN on a date` |
| 10 | [Monthly agent ranking](sql/10_monthly_agent_ranking.sql) | Who collected the most each month, and how did each agent change from the month before? | `WITH (CTE)`, `RANK() OVER`, `LAG() OVER`, `PARTITION BY`, `DATE_FORMAT` |
| 11 | [Reusable daily MIS view](sql/11_daily_mis_view.sql) | How can the team get the daily recovery position without rewriting the full query? | `CREATE VIEW`, `OR REPLACE`, `MAX on a date` |
| 12 | [Overdue list on demand (stored procedure)](sql/12_overdue_procedure.sql) | How can anyone pull the overdue list for any DPD limit without editing the SQL? | `CREATE PROCEDURE`, `IN`, `CALL` |
| 13 | [Automatic payment log (trigger)](sql/13_payment_log_trigger.sql) | How can every new payment be logged without anyone having to remember? | `CREATE TRIGGER`, `AFTER INSERT`, `NEW`, `NOW` |
| 14 | [Faster payment search with an index](sql/14_payment_date_index.sql) | How can a report find one day's payments quickly as the data grows? | `CREATE INDEX`, `EXPLAIN`, `CROSS JOIN`, `ROW_NUMBER`, `MOD, DATE_ADD` |

## How to run

1. Run [`sql/00_setup.sql`](sql/00_setup.sql) once.
2. Run any of queries 1 to 11, or 14. They are written for MySQL 8 and TiDB Cloud.
3. Queries 12 and 13 need standard MySQL, because TiDB Cloud does not support stored procedures or triggers. Run 12 before 13.

All files were tested on MySQL 8.0.

## Limits

- The sample is small, so the results show the method, not real performance.
- Recovery % treats the outstanding amount as the amount allocated before the payments.
- Any payment counts as keeping a promise, because the data has no promised amount.
