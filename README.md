# Credit union portfolio review

**Which loans should a risk analyst review first?** In this synthetic portfolio, 164 of 1,000 records carry a delinquent status. The dashboard flags 232 records using a separate risk rule. Only 58 records meet both criteria.

[Reconciliation results](documentation/findings_and_recommendations.md) · [PostgreSQL checks](sql/reconcile_portfolio.sql) · [Reproduce the analysis](sql/README.md) · [DAX definitions](documentation/dax_measures.md)

![Source delinquency ranges from 14.50% for personal loans to 18.52% for mortgages](portfolio.svg)

## Where to focus

| Product | Delinquent records | Total rows | Share |
| --- | ---: | ---: | ---: |
| Mortgage | 35 | 189 | 18.52% |
| Auto | 41 | 227 | 18.06% |
| Credit card | 31 | 193 | 16.06% |
| Home equity | 28 | 191 | 14.66% |
| Personal | 29 | 200 | 14.50% |

Auto has the most delinquent records. Mortgages have the highest observed share. Review both groups and validate identifiers before assigning cases. The synthetic data contains repeated IDs, so these percentages describe records.

## Data quality checks

The model flag missed 106 delinquent records, including 26 auto records. Of 1,000 transactions, only 184 match one account row. Another 33 have multiple matches and 783 have none. Keep transaction totals separate until the keys are repaired.

[Review the SQL for missed records and account matches](sql/risk_review.sql) after loading the four tables. The query ranks products by missed records and counts account keys before joining to preserve the original transaction totals.

## Original Power BI report

[Five-page PDF](dashboard/mock_credit_union_dashboard.pdf) · [Power BI source](dashboard/mock_credit_union_dashboard.pbix)

Read the original “Overdue Loans” card as a **risk flag**. It uses interest rate and loan amount. The source status supplies the delinquency count above. The original files preserve the measures used in this audit.

This independent project uses synthetic Mockaroo data. No customer or institution is represented.
