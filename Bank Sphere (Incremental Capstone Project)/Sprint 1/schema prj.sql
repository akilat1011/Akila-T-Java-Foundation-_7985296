CREATE DATABASE IF NOT EXISTS BankSphereDB;

USE BankSphereDB;

-- 1. Customer Table
CREATE TABLE IF NOT EXISTS Customer (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    NationalID VARCHAR(30) UNIQUE NOT NULL
);

-- 2. Account Table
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

-- 3. Branch Table
CREATE TABLE IF NOT EXISTS Branch (
    BranchID INT AUTO_INCREMENT PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL
);

-- 4. Transaction Table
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

-- 5. Card Table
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

-- 6. FraudFlag Table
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
