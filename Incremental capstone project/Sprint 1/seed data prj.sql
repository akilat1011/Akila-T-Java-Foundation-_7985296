
USE BankSphereDB;

-- 1. Customer Data
INSERT INTO Customer
(FirstName, LastName, Email, NationalID)
VALUES
('Arun', 'Kumar', 'arun@gmail.com', 'NID1001'),
('Priya', 'Sharma', 'priya@gmail.com', 'NID1002'),
('Rahul', 'Verma', 'rahul@gmail.com', 'NID1003'),
('Sneha', 'Reddy', 'sneha@gmail.com', 'NID1004'),
('Karthik', 'Rajan', 'karthik@gmail.com', 'NID1005'),
('Divya', 'Krishnan', 'divya@gmail.com', 'NID1006'),
('Vijay', 'Mohan', 'vijay@gmail.com', 'NID1007'),
('Ananya', 'Das', 'ananya@gmail.com', 'NID1008'),
('Suresh', 'Babu', 'suresh@gmail.com', 'NID1009'),
('Meena', 'Devi', 'meena@gmail.com', 'NID1010');

-- 2. Account Data
INSERT INTO Account
(CustomerID, AccountType, Balance, OpenedDate, Status)
VALUES
(1, 'Savings', 25000.00, '2025-01-10', 'Active'),
(2, 'Checking', 40000.00, '2025-02-15', 'Active'),
(3, 'Savings', 15000.00, '2025-03-20', 'Active'),
(4, 'Checking', 50000.00, '2025-04-05', 'Active'),
(5, 'Savings', 30000.00, '2025-05-12', 'Active'),
(6, 'Checking', 20000.00, '2025-06-18', 'Active'),
(7, 'Savings', 45000.00, '2025-07-22', 'Active'),
(8, 'Checking', 35000.00, '2025-08-14', 'Active'),
(9, 'Savings', 18000.00, '2025-09-09', 'Active'),
(10, 'Checking', 60000.00, '2025-10-25', 'Active');

-- 3. Branch Data
INSERT INTO Branch
(BranchName, City)
VALUES
('Main Branch', 'Coimbatore'),
('City Branch', 'Chennai'),
('North Branch', 'Bangalore'),
('South Branch', 'Hyderabad'),
('East Branch', 'Kochi'),
('West Branch', 'Mumbai'),
('Central Branch', 'Delhi'),
('Airport Branch', 'Pune'),
('Market Branch', 'Madurai'),
('Industrial Branch', 'Salem');

-- 4. Transaction Data
INSERT INTO `Transaction`
(AccountID, TransactionType, Amount, TransactionDate, RelatedAccountID)
VALUES
(1, 'Deposit', 5000.00, '2026-12-01 10:00:00', NULL),
(2, 'Withdrawal', 2000.00, '2026-12-02 11:30:00', NULL),
(3, 'Deposit', 3000.00, '2026-12-03 09:15:00', NULL),
(4, 'Transfer', 4500.00, '2026-12-04 12:00:00', 5),
(5, 'Deposit', 6000.00, '2026-12-05 14:20:00', NULL),
(6, 'Withdrawal', 1500.00, '2026-12-06 16:00:00', NULL),
(7, 'Transfer', 2500.00, '2026-12-07 10:45:00', 8),
(8, 'Deposit', 7000.00, '2026-12-08 13:30:00', NULL),
(9, 'Withdrawal', 1000.00, '2026-12-09 15:15:00', NULL),
(10, 'Deposit', 8000.00, '2026-12-10 17:00:00', NULL);

-- 5. Card Data
INSERT INTO Card
(AccountID, CardNumberMasked, ExpiryDate, Status)
VALUES
(1, '**** **** **** 0001', '2028-01-31', 'Active'),
(2, '**** **** **** 0002', '2028-02-28', 'Active'),
(3, '**** **** **** 0003', '2028-03-31', 'Active'),
(4, '**** **** **** 0004', '2028-04-30', 'Active'),
(5, '**** **** **** 0005', '2028-05-31', 'Active'),
(6, '**** **** **** 0006', '2028-06-30', 'Active'),
(7, '**** **** **** 0007', '2028-07-31', 'Active'),
(8, '**** **** **** 0008', '2028-08-31', 'Active'),
(9, '**** **** **** 0009', '2028-09-30', 'Active'),
(10, '**** **** **** 0010', '2028-10-31', 'Active');

-- 6. FraudFlag Data
INSERT INTO FraudFlag
(TransactionID, Reason, FlaggedOn, Reviewed)
VALUES
(1, 'Unusual Deposit', '2026-12-11 09:00:00', FALSE),
(2, 'Multiple Withdrawals', '2026-12-11 10:00:00', FALSE),
(3, 'Suspicious Activity', '2026-12-11 11:00:00', FALSE),
(4, 'Unusual Transfer', '2026-12-11 12:00:00', FALSE),
(5, 'Large Deposit', '2026-12-11 13:00:00', FALSE),
(6, 'Repeated Withdrawal', '2026-12-11 14:00:00', TRUE),
(7, 'Unusual Transfer', '2026-12-11 15:00:00', FALSE),
(8, 'Suspicious Deposit', '2026-12-11 16:00:00', FALSE),
(9, 'Multiple Transactions', '2026-12-11 17:00:00', FALSE),
(10, 'Unusual Activity', '2026-12-11 18:00:00', TRUE);
