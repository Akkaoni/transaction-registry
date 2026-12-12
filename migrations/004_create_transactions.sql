-- Purpose: Создание реестра финансовых операций проекта Transaction Registry.
-- Execute as: sql_developer.

CREATE TABLE transaction_registry.transactions (
    transaction_id INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    account_id INTEGER NOT NULL
        CONSTRAINT fk_transactions_account
        REFERENCES transaction_registry.accounts (account_id),
    transaction_amount NUMERIC(10,2) NOT NULL
        CONSTRAINT chk_transactions_amount
        CHECK (transaction_amount > 0),
    operation_status TEXT NOT NULL
        CONSTRAINT chk_transactions_status
        CHECK (operation_status IN ('pending', 'completed', 'failed'))
        DEFAULT 'pending',
    date_time_operation TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
