SELECT COALESCE(loan_type,'All products') AS product, COUNT(*) AS records,
       COUNT(DISTINCT loan_id) AS distinct_ids,
       COUNT(*) FILTER (WHERE status='delinquent') AS delinquent,
       ROUND(100.0 * COUNT(*) FILTER (WHERE status='delinquent') / NULLIF(COUNT(*),0),2) AS delinquent_pct,
       COUNT(*) FILTER (WHERE risk_label='Overdue') AS model_flags,
       SUM(loan_amount) AS loan_amount
FROM loans GROUP BY GROUPING SETS ((),(loan_type))
ORDER BY records DESC;

SELECT risk_label, status, COUNT(*) AS records FROM loans GROUP BY 1,2 ORDER BY 1,2;

SELECT COUNT(*) AS conflicting_ids FROM (
    SELECT loan_id FROM loans GROUP BY loan_id HAVING COUNT(DISTINCT status)>1
) conflicts;

SELECT COUNT(*) AS records, COUNT(DISTINCT account_id) AS distinct_ids,
       SUM(balance) AS balance, ROUND(AVG(balance),2) AS mean_balance FROM accounts;
SELECT COUNT(*) AS records, COUNT(DISTINCT transaction_id) AS distinct_ids,
       SUM(amount) AS volume, ROUND(AVG(amount),2) AS mean_amount, MAX(amount) AS largest FROM transactions;
SELECT COUNT(*) AS members, COUNT(*) FILTER (WHERE EXTRACT(YEAR FROM join_date)=2025) AS joined_2025 FROM members;
