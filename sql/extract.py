"""Extract only the synthetic fields required by the PostgreSQL analysis."""
from pathlib import Path
from pbixray import PBIXRay

root = Path(__file__).resolve().parents[1]
model = PBIXRay(str(root / "dashboard" / "mock_credit_union_dashboard.pbix"))
fields = {
    "members": "member_id join_date",
    "accounts": "account_id member_id account_type balance",
    "transactions": "transaction_id account_id transaction_type amount transaction_date",
    "loans": "loan_id member_id loan_type loan_amount interest_rate monthly_payment status",
}
for table, columns in fields.items():
    frame = model.get_table("public " + table)
    output = frame[columns.split()].copy()
    if table == "loans":
        output["risk_label"] = frame["Risk Status"]
    output.to_csv(root / "sql" / (table + ".csv"), index=False)
