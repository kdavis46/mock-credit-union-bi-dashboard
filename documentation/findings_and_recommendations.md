# Results from the saved Power BI model

[Run the checks](../sql/README.md) · [Measure definitions](dax_measures.md)

## Loan risk

The 1,000 records have 747 distinct loan IDs. For 119 IDs the source status varies across rows. Dividing a row count by 747 mixes two different units. No unique loan delinquency rate can be inferred without reliable keys.

| Original risk label | Current | Delinquent | Charged off |
| --- | ---: | ---: | ---: |
| Overdue | 174 | 58 | 0 |
| At Risk | 14 | 8 | 0 |
| Current | 468 | 98 | 0 |
| Charged Off | 0 | 0 | 180 |

The rule labels charged-off records first. It flags other records at 15% interest or higher, or at least $500,000 with interest at or above 10%. Using that flag for collections would miss 106 delinquent records. Use source status for this review and require due dates and payment history for a days-past-due analysis.

Loan amounts sum to $333,790,060.89. The available data does not establish outstanding principal.

## Accounts, members and transactions

| Measure | Reconciled value |
| --- | ---: |
| Member IDs | 1,000 |
| Joined during calendar 2025 | 88 |
| Account rows / distinct account IDs | 1,000 / 896 |
| Total balance / average per row | $149,265,002.54 / $149,265.00 |
| Transaction rows / distinct transaction IDs | 1,000 / 971 |
| Transaction volume / average per row | $26,524,498.18 / $26,524.50 |
| Largest transaction | $52,999.60 |

The two accounts-per-member cards use different numerators. One divides 1,000 rows by 1,000 members. The other divides 896 distinct IDs by 1,000 members and rounds to 0.90. The original membership card uses a rolling year definition, so its value can change.
