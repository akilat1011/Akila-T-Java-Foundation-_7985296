CREATE DATABASE IF NOT EXISTS BankSphereDB;

USE BankSphereDB;

CREATE TABLE IF NOT EXISTS Customer (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    NationalID VARCHAR(30) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS Account (
    AccountID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    AccountType VARCHAR(20) NOT NULL,
    Balance DECIMAL(15,2) NOT NULL CHECK (Balance >= 0),
    OpenedDate DATE NOT NULL,
    Status VARCHAR(20) DEFAULT 'Active',
    CONSTRAINT fk_account_customer
        FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID)
);

CREATE TABLE IF NOT EXISTS Branch (
    BranchID INT AUTO_INCREMENT PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS `Transaction` (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    AccountID INT NOT NULL,
    TransactionType VARCHAR(20) NOT NULL,
    Amount DECIMAL(15,2) NOT NULL CHECK (Amount > 0),
    TransactionDate DATETIME NOT NULL,
    RelatedAccountID INT NULL,
    CONSTRAINT fk_transaction_account
        FOREIGN KEY (AccountID)
        REFERENCES Account(AccountID)
);

CREATE TABLE IF NOT EXISTS Card (
    CardID INT AUTO_INCREMENT PRIMARY KEY,
    AccountID INT NOT NULL,
    CardNumberMasked VARCHAR(20) UNIQUE NOT NULL,
    ExpiryDate DATE NOT NULL,
    Status VARCHAR(20) DEFAULT 'Active',
    CONSTRAINT fk_card_account
        FOREIGN KEY (AccountID)
        REFERENCES Account(AccountID)
);

CREATE TABLE IF NOT EXISTS FraudFlag (
    FlagID INT AUTO_INCREMENT PRIMARY KEY,
    TransactionID INT NOT NULL,
    Reason VARCHAR(200) NOT NULL,
    FlaggedOn DATETIME NOT NULL,
    Reviewed BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_fraud_transaction
        FOREIGN KEY (TransactionID)
        REFERENCES `Transaction`(TransactionID)
);

INSERT IGNORE INTO Customer
(CustomerID, FirstName, LastName, Email, NationalID)
VALUES
(1,'Arun','Kumar','arun@gmail.com','NID1001'),
(2,'Priya','Sharma','priya@gmail.com','NID1002'),
(3,'Rahul','Verma','rahul@gmail.com','NID1003'),
(4,'Sneha','Reddy','sneha@gmail.com','NID1004'),
(5,'Karthik','Rajan','karthik@gmail.com','NID1005'),
(6,'Divya','Krishnan','divya@gmail.com','NID1006'),
(7,'Vijay','Mohan','vijay@gmail.com','NID1007'),
(8,'Ananya','Das','ananya@gmail.com','NID1008'),
(9,'Suresh','Babu','suresh@gmail.com','NID1009'),
(10,'Meena','Devi','meena@gmail.com','NID1010');

INSERT IGNORE INTO Account
(AccountID, CustomerID, AccountType, Balance, OpenedDate, Status)
VALUES
(1,1,'Savings',25000,'2025-01-10','Active'),
(2,2,'Checking',40000,'2025-02-15','Active'),
(3,3,'Savings',15000,'2025-03-20','Active'),
(4,4,'Checking',50000,'2025-04-05','Active'),
(5,5,'Savings',30000,'2025-05-12','Active'),
(6,6,'Checking',20000,'2025-06-18','Active'),
(7,7,'Savings',45000,'2025-07-22','Active'),
(8,8,'Checking',35000,'2025-08-14','Active'),
(9,9,'Savings',18000,'2025-09-09','Active'),
(10,10,'Checking',60000,'2025-10-25','Active');

INSERT IGNORE INTO Branch
(BranchID, BranchName, City)
VALUES
(1,'Main Branch','Coimbatore'),
(2,'City Branch','Chennai'),
(3,'North Branch','Bangalore'),
(4,'South Branch','Hyderabad'),
(5,'East Branch','Kochi'),
(6,'West Branch','Mumbai'),
(7,'Central Branch','Delhi'),
(8,'Airport Branch','Pune'),
(9,'Market Branch','Madurai'),
(10,'Industrial Branch','Salem');

INSERT IGNORE INTO `Transaction`
(TransactionID, AccountID, TransactionType, Amount, TransactionDate, RelatedAccountID)
VALUES
(1,1,'Deposit',5000,'2026-12-01 10:00:00',NULL),
(2,2,'Withdrawal',2000,'2026-12-02 11:30:00',NULL),
(3,3,'Deposit',3000,'2026-12-03 09:15:00',NULL),
(4,4,'Transfer',4500,'2026-12-04 12:00:00',5),
(5,5,'Deposit',6000,'2026-12-05 14:20:00',NULL),
(6,6,'Withdrawal',1500,'2026-12-06 16:00:00',NULL),
(7,7,'Transfer',2500,'2026-12-07 10:45:00',8),
(8,8,'Deposit',7000,'2026-12-08 13:30:00',NULL),
(9,9,'Withdrawal',1000,'2026-12-09 15:15:00',NULL),
(10,10,'Deposit',8000,'2026-12-10 17:00:00',NULL);

INSERT IGNORE INTO Card
(CardID, AccountID, CardNumberMasked, ExpiryDate, Status)
VALUES
(1,1,'**** **** **** 0001','2028-01-31','Active'),
(2,2,'**** **** **** 0002','2028-02-28','Active'),
(3,3,'**** **** **** 0003','2028-03-31','Active'),
(4,4,'**** **** **** 0004','2028-04-30','Active'),
(5,5,'**** **** **** 0005','2028-05-31','Active'),
(6,6,'**** **** **** 0006','2028-06-30','Active'),
(7,7,'**** **** **** 0007','2028-07-31','Active'),
(8,8,'**** **** **** 0008','2028-08-31','Active'),
(9,9,'**** **** **** 0009','2028-09-30','Active'),
(10,10,'**** **** **** 0010','2028-10-31','Active');

INSERT IGNORE INTO FraudFlag
(FlagID, TransactionID, Reason, FlaggedOn, Reviewed)
VALUES
(1,1,'Unusual Deposit','2026-12-11 09:00:00',FALSE),
(2,2,'Multiple Withdrawals','2026-12-11 10:00:00',FALSE),
(3,3,'Suspicious Activity','2026-12-11 11:00:00',FALSE),
(4,4,'Unusual Transfer','2026-12-11 12:00:00',FALSE),
(5,5,'Large Deposit','2026-12-11 13:00:00',FALSE),
(6,6,'Repeated Withdrawal','2026-12-11 14:00:00',TRUE),
(7,7,'Unusual Transfer','2026-12-11 15:00:00',FALSE),
(8,8,'Suspicious Deposit','2026-12-11 16:00:00',FALSE),
(9,9,'Multiple Transactions','2026-12-11 17:00:00',FALSE),
(10,10,'Unusual Activity','2026-12-11 18:00:00',TRUE);

SHOW TABLES;

SELECT 'Customer' AS TableName, COUNT(*) AS TotalRecords FROM Customer
UNION ALL
SELECT 'Account', COUNT(*) FROM Account
UNION ALL
SELECT 'Branch', COUNT(*) FROM Branch
UNION ALL
SELECT 'Transaction', COUNT(*) FROM `Transaction`
UNION ALL
SELECT 'Card', COUNT(*) FROM Card
UNION ALL
SELECT 'FraudFlag', COUNT(*) FROM FraudFlag;

SELECT * FROM Customer;
SELECT * FROM Account;
SELECT * FROM Branch;
SELECT * FROM `Transaction`;
SELECT * FROM Card;
SELECT * FROM FraudFlag;

SELECT TABLE_NAME, CONSTRAINT_NAME, CONSTRAINT_TYPE
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'BankSphereDB'
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;

SELECT CONSTRAINT_NAME, CHECK_CLAUSE
FROM information_schema.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'BankSphereDB';

SELECT TABLE_NAME, COLUMN_NAME,
       REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'BankSphereDB'
AND REFERENCED_TABLE_NAME IS NOT NULL;
