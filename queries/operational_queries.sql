-- Queries reproduced from completed exercises.
SELECT * FROM transaction_registry.clients ORDER BY client_lastname DESC;
SELECT * FROM transaction_registry.accounts WHERE balance > 0;
SELECT * FROM transaction_registry.accounts WHERE currency IN ('USD', 'EUR');
SELECT * FROM transaction_registry.transactions WHERE operation_status = 'pending';
-- Numeric comparison only: amounts may be denominated in different currencies.
SELECT * FROM transaction_registry.transactions
WHERE transaction_amount >= 100 ORDER BY transaction_amount DESC;
SELECT COUNT(*) FROM transaction_registry.transactions;
