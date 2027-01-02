CREATE DATABASE IF NOT EXISTS bank_account;
USE bank_account;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100),
    account_type VARCHAR(20) NOT NULL,
    balance DECIMAL(12,2) NOT NULL,
    last_txn_date DATETIME,
    CONSTRAINT chk_savings_balance
    CHECK (account_type <> 'Savings' OR balance >= 0)
) ENGINE=InnoDB;

CREATE TABLE account_transaction (
    txn_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    txn_type VARCHAR(20),
    amount DECIMAL(12,2) NOT NULL,
    txn_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (account_id)
    REFERENCES accounts(account_id)
) ENGINE=InnoDB;

CREATE TABLE transaction_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    txn_id INT,
    action_type VARCHAR(10),
    old_account_id INT,
    new_account_id INT,
    old_amount DECIMAL(12,2),
    new_amount DECIMAL(12,2),
    changed_by VARCHAR(255),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO accounts VALUES
(1, 'Arun', 'Savings', 10000, NULL),
(2, 'Priya', 'Savings', 15000, NULL),
(3, 'Kumar', 'Savings', 20000, NULL),
(4, 'Divya', 'Savings', 12000, NULL),
(5, 'Ravi', 'Savings', 2000, NULL);

DELIMITER $$

CREATE TRIGGER before_balance_update
BEFORE UPDATE ON accounts
FOR EACH ROW
BEGIN
    IF NEW.account_type = 'Savings'
       AND NEW.balance < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Savings account balance cannot be negative';
    END IF;
END$$

CREATE TRIGGER after_transaction_insert
AFTER INSERT ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO transaction_audit
    (txn_id, action_type, new_account_id,
     new_amount, changed_by)
    VALUES
    (NEW.txn_id, 'INSERT', NEW.account_id,
     NEW.amount, USER());

    UPDATE accounts
    SET last_txn_date = (
        SELECT MAX(txn_date)
        FROM account_transaction
        WHERE account_id = NEW.account_id
    )
    WHERE account_id = NEW.account_id;
END$$

CREATE TRIGGER after_transaction_update
AFTER UPDATE ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO transaction_audit
    (txn_id, action_type, old_account_id,
     new_account_id, old_amount,
     new_amount, changed_by)
    VALUES
    (NEW.txn_id, 'UPDATE', OLD.account_id,
     NEW.account_id, OLD.amount,
     NEW.amount, USER());

    UPDATE accounts
    SET last_txn_date = (
        SELECT MAX(txn_date)
        FROM account_transaction
        WHERE account_id = accounts.account_id
    )
    WHERE account_id IN
    (OLD.account_id, NEW.account_id);
END$$

CREATE TRIGGER after_transaction_delete
AFTER DELETE ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO transaction_audit
    (txn_id, action_type, old_account_id,
     old_amount, changed_by)
    VALUES
    (OLD.txn_id, 'DELETE', OLD.account_id,
     OLD.amount, USER());

    UPDATE accounts
    SET last_txn_date = (
        SELECT MAX(txn_date)
        FROM account_transaction
        WHERE account_id = OLD.account_id
    )
    WHERE account_id = OLD.account_id;
END$$

DELIMITER ;
