-- Purpose: Синтетические начальные данные для свежесозданных таблиц.
-- Execute as: sql_developer.
-- Requires fresh identity sequences starting at 1. Run once.

BEGIN;

INSERT INTO transaction_registry.clients (client_firstname, client_lastname)
VALUES
    ('Artem', 'Kozlov'),
    ('Ivan', 'Ivanov'),
    ('Sergey', 'Morozov'),
    ('Artur', 'Osipov'),
    ('Elena', 'Smirnova');

INSERT INTO transaction_registry.accounts (client_id, currency, account_number, balance)
VALUES
    (1, 'KGS', '0000000000000001', 15000.50),
    (1, 'USD', '0000000000000002', 250.00),
    (2, 'EUR', '0000000000000003', 1200.00),
    (2, 'KGS', '0000000000000004', 45000.00),
    (3, 'USD', '0000000000000005', 0.00),
    (4, 'KGS', '0000000000000006', 8500.75),
    (4, 'EUR', '0000000000000007', 300.00);

INSERT INTO transaction_registry.transactions (account_id, transaction_amount, operation_status)
VALUES
    (1, 1500.50, 'completed'),
    (1, 250.00, 'pending'),
    (1, 5000.00, 'completed'),
    (2, 100.00, 'failed'),
    (2, 50.00, 'completed'),
    (3, 200.00, 'completed'),
    (3, 75.50, 'pending'),
    (4, 10000.00, 'completed'),
    (4, 3500.00, 'pending'),
    (4, 500.00, 'failed'),
    (5, 150.00, 'failed'),
    (6, 1000.00, 'completed'),
    (6, 450.75, 'completed'),
    (7, 80.00, 'pending'),
    (7, 120.00, 'completed');

COMMIT;
