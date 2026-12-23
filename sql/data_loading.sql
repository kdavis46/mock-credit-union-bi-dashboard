\copy members FROM 'members.csv' CSV HEADER
\copy accounts(account_id,member_id,account_type,balance) FROM 'accounts.csv' CSV HEADER
\copy transactions(transaction_id,account_id,transaction_type,amount,transaction_date) FROM 'transactions.csv' CSV HEADER
\copy loans(loan_id,member_id,loan_type,loan_amount,interest_rate,monthly_payment,status,risk_label) FROM 'loans.csv' CSV HEADER
