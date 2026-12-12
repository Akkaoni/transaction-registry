# Transaction Registry

A PostgreSQL 17 learning project for registering bank clients, accounts and financial operations. All records are synthetic; this is not a production banking system.

## Data model

```mermaid
erDiagram
    CLIENTS ||--o{ ACCOUNTS : owns
    ACCOUNTS ||--o{ TRANSACTIONS : records
    CLIENTS {
        integer client_id PK
        varchar client_firstname
        varchar client_lastname
        date registration_date
    }
    ACCOUNTS {
        integer account_id PK
        integer client_id FK
        char currency
        text account_number UK
        numeric balance
    }
    TRANSACTIONS {
        integer transaction_id PK
        integer account_id FK
        numeric transaction_amount
        text operation_status
        timestamptz date_time_operation
    }
```

## Features

- Identity primary keys, foreign keys and one-to-many relationships.
- NOT NULL, UNIQUE, CHECK and DEFAULT constraints.
- Decimal monetary amounts, KGS/USD/EUR currencies and three operation statuses.
- SQL filtering, sorting, CRUD and manual COMMIT/ROLLBACK.
- Separate administrator and developer roles and ordered SQL scripts.

## Run locally

Requirements: PostgreSQL 17, DBeaver or psql, a fresh disposable database and existing roles named sql_admin and sql_developer. Both need connection access; sql_admin must be authorized to create a schema owned by sql_developer (for example, as a local lab superuser). Role provisioning is environment-specific and not included. Never use production credentials.

Execute the files in order in the same database, committing DDL if auto-commit is disabled.

| File | Role |
|---|---|
| [001_create_schema.sql](migrations/001_create_schema.sql) | sql_admin |
| [002_create_clients.sql](migrations/002_create_clients.sql) | sql_developer |
| [003_create_accounts.sql](migrations/003_create_accounts.sql) | sql_developer |
| [004_create_transactions.sql](migrations/004_create_transactions.sql) | sql_developer |
| [005_seed_data.sql](migrations/005_seed_data.sql) | sql_developer |

Run the seed script once in full on fresh tables with identity sequences starting at 1. Do not rerun scripts over an existing populated schema.

Expected row counts: 5 clients, 7 accounts and 15 transactions.

See [operational queries](queries/operational_queries.sql) and [manual test results](tests/TEST_RESULTS.md).

## Limitations

The registry does not execute payments or automatically update balances. It has no currency conversion, ledger, audit trail, status-transition enforcement or explicit concurrency controls. Account numbers are checked for length and ordinary spaces, not for digits only. Amounts in different currencies cannot be interpreted as comparable monetary totals. Migration scripts are manually applied. No production security or performance claims are made.

## Project scope

SQL implementation and manual exercises were completed by the learner with instructional feedback. Formatting, documentation and portfolio packaging were assisted by AI. This project demonstrates foundational SQL skills, not commercial banking experience.
