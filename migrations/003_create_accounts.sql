-- Purpose: Создание таблицы банковских счетов проекта Transaction Registry.
-- Execute as: sql_developer.

CREATE TABLE transaction_registry.accounts (
    account_id INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    client_id INTEGER NOT NULL
        CONSTRAINT fk_accounts_client
        REFERENCES transaction_registry.clients (client_id),
    currency CHAR(3) NOT NULL
        CONSTRAINT chk_accounts_currency
        CHECK (currency IN ('KGS', 'USD', 'EUR')),
    account_number TEXT UNIQUE NOT NULL
        CONSTRAINT chk_accounts_number
        CHECK (LENGTH(account_number) = 16
            AND REPLACE(account_number, ' ', '') = account_number),
    balance NUMERIC(10,2) NOT NULL
        CONSTRAINT chk_accounts_balance
        CHECK (balance >= 0)
        DEFAULT 0
);
