# Credit union portfolio review

**[Karl Davis · All 10 projects](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio)**  
[Ellie Receptionist](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/ellie) · [AI Research Workflow](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/research) · [n8n Waitlist](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/waitlist) · [Zayis Business Tools](https://github.com/kdavis46/karithru-agentic-system/tree/main/portfolio/zayis)

[View the five-page report](dashboard/mock_credit_union_dashboard.pdf) · [Download the Power BI file](dashboard/mock_credit_union_dashboard.pbix) · [Review the SQL](sql/) · [Read the findings](documentation/findings_and_recommendations.md)

**Which numbers should a risk team investigate before deciding where to focus collections?** This independent project uses synthetic Mockaroo data and a PostgreSQL model to examine lending, deposits and member activity. Power BI and DAX bring those views together in one report.

## What the report shows

| Question | Evidence in the export | Next check |
| --- | --- | --- |
| How large is the loan book? | $333.79M in reported loan exposure and 232 overdue loans | Compare overdue counts and balances by loan type using the same population. |
| How concentrated are deposits? | $149.27M in reported balances and 896 accounts on the executive page | Compare the largest balances with the portfolio total and verify the account count. |
| Is activity changing? | The executive page shows 971 transactions and 88 new members last year | Compare complete periods and distinguish unique IDs from rows. |

## Reading the report

Start with the executive page. Use **Customer Insights** and **Transaction Analysis** to explore membership and activity. **Account Performance** highlights balance outliers. **Loan Portfolio Health** separates exposure, borrower amounts and overdue counts by product.

The earlier analysis used 747 loans as its denominator. The updated export displays a rounded **1K**. I report the overdue count here and leave the rate open until the filter context and record grain are reconciled. [Run the reconciliation checks](sql/reconcile_portfolio.sql).

## Working with the project

The PDF opens without Power BI. Download the PBIX and open it in Power BI Desktop to explore filters. A data refresh requires a compatible PostgreSQL source and local connection settings. The SQL files show the analytical logic. No live financial institution or customer data is represented.
