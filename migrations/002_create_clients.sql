-- Purpose: Создание таблицы клиентов проекта Transaction Registry.
-- Execute as: sql_developer.

CREATE TABLE transaction_registry.clients (
    client_id INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    client_firstname VARCHAR(50) NOT NULL
        CONSTRAINT chk_clients_firstname
        CHECK (LENGTH(TRIM(client_firstname)) > 0),
    client_lastname VARCHAR(50) NOT NULL
        CONSTRAINT chk_clients_lastname
        CHECK (LENGTH(TRIM(client_lastname)) > 0),
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE
);
