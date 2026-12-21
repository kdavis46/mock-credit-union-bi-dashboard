-- PostgreSQL. Run on the synthetic source before joining tables.
-- Inspect available identifier columns first.
SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema = current_schema()
  AND table_name IN ('loans', 'accounts', 'transactions')
ORDER BY table_name, ordinal_position;

-- Compare portfolio and product totals. Each rate uses the same row grain.
SELECT CASE WHEN GROUPING(loan_type) = 1 THEN 'All loans' ELSE loan_type END AS product,
       COUNT(*) AS rows_in_scope,
       COUNT(DISTINCT loan_id) AS unique_loan_ids,
       COUNT(*) FILTER (WHERE status = 'Overdue') AS overdue_rows,
       COUNT(DISTINCT loan_id) FILTER (WHERE status = 'Overdue') AS overdue_ids,
       ROUND(100.0 * COUNT(*) FILTER (WHERE status = 'Overdue') / NULLIF(COUNT(*), 0), 2) AS overdue_row_pct,
       SUM(loan_amount) FILTER (WHERE status = 'Overdue') AS overdue_loan_amount
FROM loans
GROUP BY GROUPING SETS ((), (loan_type));

SELECT COUNT(*) AS rows_in_scope, COUNT(DISTINCT account_id) AS unique_accounts,
       COUNT(balance) AS populated_balances, SUM(balance) AS total_balance,
       AVG(balance) AS average_per_populated_row
FROM accounts;

SELECT COUNT(*) AS rows_in_scope, COUNT(DISTINCT transaction_id) AS unique_transactions,
       COUNT(*) FILTER (WHERE transaction_id IS NULL) AS missing_ids
FROM transactions;
