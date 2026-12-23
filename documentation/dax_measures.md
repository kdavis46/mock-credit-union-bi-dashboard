# Power BI measure guide

The saved Overdue Loans measure counts rows where Risk Status equals Overdue. Use these separate measures for a revised report. Format the rate as a percentage.

```DAX
Loan Records = COUNTROWS('public loans')

Delinquent Records =
CALCULATE([Loan Records], 'public loans'[status] = "delinquent")

Delinquent Record Share =
DIVIDE([Delinquent Records], CALCULATE([Loan Records], REMOVEFILTERS('public loans'[status])))

Risk Flags =
CALCULATE([Loan Records], 'public loans'[Risk Status] = "Overdue")

Account Records = COUNTROWS('public accounts')

Distinct Account IDs = DISTINCTCOUNT('public accounts'[account_id])

Average Balance per Record = AVERAGE('public accounts'[balance])

Transaction Records = COUNTROWS('public transactions')

Distinct Transaction IDs = DISTINCTCOUNT('public transactions'[transaction_id])
```

Keep product filters active when comparing rates. Clear status and risk slicers to reproduce the portfolio totals.
