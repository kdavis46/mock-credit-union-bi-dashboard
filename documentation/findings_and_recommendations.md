# Portfolio review notes

[Report](../dashboard/mock_credit_union_dashboard.pdf) · [SQL checks](../sql/reconcile_portfolio.sql)

## Loan risk

Page 5 shows 232 overdue loans. The prior write-up used 747 as the base (31.1%). The latest report displays 1K loans, and the mix chart labels 227 loans as 22.7%. That suggests a base near 1,000. Confirm whether 747 reflects a subset, distinct IDs or an older extract. Compare the SQL results against the DAX measures with filters cleared.

Rank loan types by both overdue share and dollars outstanding. A high count can simply reflect a larger product line. Confirm whether loan_amount represents original principal or current exposure before interpreting the dollar totals.

## Accounts and activity

Page 4 reports 896 accounts and 0.90 accounts per member. Page 2 displays 1.00 average accounts. Check the population of members included in each average and compare row counts with distinct identifiers. A balance of $149.27M divided by 896 is about $166.6K, while the displayed average is $149.27K. Verify the denominator before using that KPI.

Page 1 reports 971 transactions. Compare distinct transaction IDs against the underlying rows grouped by type before reconciling the mix chart.

## Membership

The dashboard reports 88 new members last year. Compare equal observation windows and check for partial years before drawing a growth conclusion. New-member counts alone cannot establish retention.
