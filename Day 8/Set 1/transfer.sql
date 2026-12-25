CREATE DATABASE IF NOT EXISTS BankDB;
USE BankDB;

DROP TABLE IF EXISTS Transactions;
DROP TABLE IF EXISTS Accounts;

CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(50),
    balance DECIMAL(12,2),
    account_status VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    transaction_type VARCHAR(20),
    amount DECIMAL(12,2),
    balance_after DECIMAL(12,2),
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
) ENGINE=InnoDB;

INSERT INTO Accounts VALUES
(101, 'Arun', 10000, 'ACTIVE'),
(102, 'Priya', 5000, 'ACTIVE'),
(103, 'Kumar', 3000, 'INACTIVE');

-- TASK 1: Successful Funds Transfer

DELIMITER //

CREATE PROCEDURE transfer_funds(
    IN sender INT,
    IN receiver INT,
    IN amt DECIMAL(12,2)
)
BEGIN
    DECLARE sender_balance DECIMAL(12,2);
    DECLARE sender_status VARCHAR(20);
    DECLARE receiver_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT balance, account_status
    INTO sender_balance, sender_status
    FROM Accounts
    WHERE account_id = sender
    FOR UPDATE;

    SELECT account_status INTO receiver_status
    FROM Accounts
    WHERE account_id = receiver
    FOR UPDATE;

    IF amt <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid amount';
    END IF;

    IF sender_status <> 'ACTIVE'
       OR receiver_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account inactive';
    END IF;

    IF sender_balance < amt THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance';
    END IF;

    UPDATE Accounts
    SET balance = balance - amt
    WHERE account_id = sender;

    UPDATE Accounts
    SET balance = balance + amt
    WHERE account_id = receiver;

    INSERT INTO Transactions
    (account_id, transaction_type, amount, balance_after)
    SELECT account_id, 'DEBIT', amt, balance
    FROM Accounts WHERE account_id = sender;

    INSERT INTO Transactions
    (account_id, transaction_type, amount, balance_after)
    SELECT account_id, 'CREDIT', amt, balance
    FROM Accounts WHERE account_id = receiver;

    COMMIT;
END//

DELIMITER ;

CALL transfer_funds(101, 102, 1000);

SELECT * FROM Accounts;
SELECT * FROM Transactions;


-- TASK 2: Demonstrate Rollback

START TRANSACTION;

UPDATE Accounts
SET balance = balance - 1000
WHERE account_id = 101;

-- Deliberate error: duplicate primary key
INSERT INTO Transactions
(transaction_id, account_id, transaction_type, amount, balance_after)
VALUES (9999, 101, 'DEBIT', 1000, 8000);

-- Execute ROLLBACK after the error
-- Run this separately if the INSERT fails:
ROLLBACK;

SELECT * FROM Accounts;


-- TASK 3: SAVEPOINT

START TRANSACTION;

UPDATE Accounts
SET balance = balance - 500
WHERE account_id = 101;

UPDATE Accounts
SET balance = balance + 500
WHERE account_id = 102;

SAVEPOINT after_transfer;

-- Fee posting
UPDATE Accounts
SET balance = balance - 25
WHERE account_id = 101;

ROLLBACK TO SAVEPOINT after_transfer;

COMMIT;

SELECT * FROM Accounts;


-- TASK 5: AUTOCOMMIT

SELECT @@autocommit;

SET autocommit = 0;

START TRANSACTION;

UPDATE Accounts
SET balance = balance + 100
WHERE account_id = 102;

ROLLBACK;

SELECT * FROM Accounts;

SET autocommit = 1;
