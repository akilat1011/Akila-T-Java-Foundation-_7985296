USE bank_account;

SELECT * FROM accounts;

INSERT INTO account_transaction
VALUES
(101, 1, 'Deposit', 5000, '2027-01-01 10:00:00'),
(102, 2, 'Withdrawal', 2000, '2027-01-01 11:00:00'),
(103, 1, 'Deposit', 3000, '2027-01-02 10:00:00');

SELECT * FROM transaction_audit;

SELECT account_id, last_txn_date
FROM accounts;

UPDATE account_transaction
SET amount = 6000
WHERE txn_id = 101;

SELECT * FROM transaction_audit;

DELETE FROM account_transaction
WHERE txn_id = 103;

SELECT * FROM transaction_audit;

SELECT account_id, last_txn_date
FROM accounts;

START TRANSACTION;

UPDATE accounts
SET balance = balance - 5000
WHERE account_id IN (1, 2, 3, 4, 5);

SELECT * FROM accounts;

ROLLBACK;

SELECT * FROM accounts;

SELECT
    TRIGGER_NAME,
    EVENT_MANIPULATION,
    EVENT_OBJECT_TABLE,
    ACTION_TIMING
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'bank_account';
