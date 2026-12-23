-- Compare a model flag with the status field at record level.
WITH checks AS (
    SELECT loan_type, status = 'delinquent' AS delinquent, risk_label = 'Overdue' AS flagged
    FROM loans
), products AS (
    SELECT loan_type,
           COUNT(*) FILTER (WHERE delinquent) AS recorded,
           COUNT(*) FILTER (WHERE delinquent AND flagged) AS matched,
           COUNT(*) FILTER (WHERE delinquent AND NOT flagged) AS missed,
           COUNT(*) FILTER (WHERE NOT delinquent AND flagged) AS other_flags
    FROM checks GROUP BY loan_type
)
SELECT *, ROUND(100.0 * matched / NULLIF(recorded,0),2) AS coverage_pct,
       DENSE_RANK() OVER (ORDER BY missed DESC) AS review_rank,
       SUM(missed) OVER () AS portfolio_misses
FROM products ORDER BY review_rank, loan_type;

-- Quantify the effect of nonunique keys without inflating transaction totals.
WITH keys AS (
    SELECT account_id, COUNT(*) AS matches FROM accounts GROUP BY account_id
), classified AS (
    SELECT t.amount, CASE WHEN k.matches IS NULL THEN 'Unmatched'
                          WHEN k.matches=1 THEN 'Unique'
                          ELSE 'Ambiguous' END AS linkage
    FROM transactions t LEFT JOIN keys k USING (account_id)
)
SELECT linkage, COUNT(*) AS records, SUM(amount) AS volume
FROM classified GROUP BY linkage ORDER BY linkage;
