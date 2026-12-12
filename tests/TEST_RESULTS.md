# Manual test results

Recorded from DBeaver execution screenshots, December 2026. These are manual observations, not an automated test suite.

| Scenario | Observed result |
|---|---|
| Account for nonexistent client | Rejected (23503) |
| Duplicate account number | Rejected (23505) |
| Unsupported currency RUB | Rejected (23514) |
| Short account number or embedded ordinary space | Rejected (23514) |
| Negative account balance | Rejected (23514) |
| Delete client with linked accounts | Rejected (23503) |
| Delete client without accounts, then rollback | Client restored |
| Transaction for nonexistent account | Rejected (23503) |
| Zero or negative transaction amount | Rejected (23514) |
| NULL transaction status | Rejected (23502) |
| Unsupported transaction status | Rejected (23514) |
| Update transaction amount and account reference | Accepted and committed |
| Deploy schema and seed data in separate test database | 5 clients, 7 accounts, 15 transactions |

Constraint and CRUD tests were performed in the development database; deployment and row counts were checked in a separate test database on 2026-12-12. Not all negative cases were repeated there. Default status behavior was not separately established by the evidence. No production or concurrency testing was performed.
