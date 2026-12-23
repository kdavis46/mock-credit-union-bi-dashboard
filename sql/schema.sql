-- Synthetic source identifiers repeat. Preserve rows for reconciliation.
CREATE TABLE members (member_id bigint PRIMARY KEY, join_date date);
CREATE TABLE accounts (
    row_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    account_id bigint, member_id bigint, account_type text, balance numeric
);
CREATE TABLE transactions (
    row_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    transaction_id bigint, account_id bigint, transaction_type text,
    amount numeric, transaction_date date
);
CREATE TABLE loans (
    row_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    loan_id bigint, member_id bigint, loan_type text, loan_amount numeric,
    interest_rate numeric, monthly_payment numeric, status text, risk_label text
);
