CREATE DATABASE IF NOT EXISTS BankLoanDB;
USE BankLoanDB;

DROP TABLE IF EXISTS guarantors;
DROP TABLE IF EXISTS repayments;
DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS branches;

CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL
);

CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    loan_type VARCHAR(50) NOT NULL,
    principal_amount DECIMAL(12,2) NOT NULL,
    outstanding_amount DECIMAL(12,2) NOT NULL,
    total_installments INT NOT NULL,
    paid_installments INT NOT NULL,
    next_due_date DATE NOT NULL,
    loan_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

CREATE TABLE repayments (
    repayment_id INT PRIMARY KEY,
    loan_id INT NOT NULL,
    repayment_date DATE NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

CREATE TABLE guarantors (
    guarantor_id INT PRIMARY KEY,
    loan_id INT NOT NULL,
    guarantor_customer_id INT NOT NULL,
    relationship_to_borrower VARCHAR(40) NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id),
    FOREIGN KEY (guarantor_customer_id) REFERENCES customers(customer_id)
);

INSERT INTO branches VALUES
(1, 'Chennai Main Branch', 'Chennai'),
(2, 'Coimbatore Branch', 'Coimbatore'),
(3, 'Madurai Branch', 'Madurai'),
(4, 'Trichy Branch', 'Trichy'),
(5, 'Salem Branch', 'Salem');

INSERT INTO customers VALUES
(101, 'Arun Kumar', 'Chennai'),
(102, 'Priya Sharma', 'Coimbatore'),
(103, 'Karthik Raj', 'Madurai'),
(104, 'Meena Devi', 'Trichy'),
(105, 'Rahul Verma', 'Salem'),
(106, 'Divya S', 'Coimbatore'),
(107, 'Vijay Anand', 'Chennai'),
(108, 'Nisha R', 'Madurai'),
(109, 'Sanjay P', 'Erode'),
(110, 'Asha M', 'Trichy');

INSERT INTO loans VALUES
(2001,101,1,'Home',1500000.00,1200000.00,120,90,'2026-08-01','Active'),
(2002,102,2,'Vehicle',600000.00,420000.00,60,52,'2026-11-01','Active'),
(2003,103,3,'Personal',300000.00,180000.00,36,28,'2026-10-15','Active'),
(2004,104,1,'Education',500000.00,350000.00,48,40,'2026-12-01','Active'),
(2005,105,2,'Home',2000000.00,1750000.00,180,150,'2026-07-01','Active'),
(2006,106,3,'Vehicle',800000.00,500000.00,72,60,'2026-09-01','Active'),
(2007,107,1,'Business',1200000.00,800000.00,96,70,'2026-11-15','Active'),
(2008,108,4,'Personal',250000.00,90000.00,24,20,'2026-12-10','Active'),
(2009,109,2,'Education',400000.00,250000.00,48,35,'2026-10-01','Active'),
(2010,110,3,'Home',1800000.00,1400000.00,180,130,'2026-08-15','Active'),
(2011,101,2,'Vehicle',450000.00,200000.00,48,30,'2026-12-05','Active'),
(2012,103,1,'Personal',350000.00,100000.00,36,30,'2026-12-15','Active');

INSERT INTO repayments VALUES
(1,2001,'2026-10-10',25000.00),
(2,2001,'2026-11-10',25000.00),
(3,2002,'2026-11-05',12000.00),
(4,2003,'2026-09-15',9000.00),
(5,2004,'2026-12-05',11000.00),
(6,2005,'2026-08-01',30000.00),
(7,2006,'2026-10-01',15000.00),
(8,2007,'2026-09-15',20000.00),
(9,2008,'2026-12-12',8000.00),
(10,2009,'2026-10-05',10000.00),
(11,2010,'2026-08-20',28000.00),
(12,2011,'2026-10-05',14000.00);

INSERT INTO guarantors VALUES
(1,2001,102,'Sibling'),
(2,2002,101,'Friend'),
(3,2003,104,'Parent'),
(4,2005,106,'Spouse'),
(5,2007,103,'Sibling'),
(6,2010,108,'Friend');

-- QUERY 1: Loans overdue by more than three instalments.
-- INNER JOIN is used because each loan must belong to a known customer and branch.
SELECT l.loan_id, c.customer_name, b.branch_name,
       l.total_installments - l.paid_installments AS unpaid_installments,
       l.outstanding_amount, l.next_due_date
FROM loans l
INNER JOIN customers c ON c.customer_id = l.customer_id
INNER JOIN branches b ON b.branch_id = l.branch_id
WHERE l.loan_status = 'Active'
  AND l.total_installments - l.paid_installments > 3
  AND l.next_due_date < CURDATE()
ORDER BY unpaid_installments DESC;

-- QUERY 2: Customers with loans in more than one branch.
-- GROUP BY combines a customer's loans; HAVING filters the grouped result.
SELECT c.customer_id, c.customer_name,
       COUNT(DISTINCT l.branch_id) AS branch_count
FROM customers c
INNER JOIN loans l ON l.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;

-- QUERY 3: Guarantors who are also borrowers (self-related entity comparison).
-- The customers table is joined twice: once for the guarantor and once for the borrower.
SELECT DISTINCT gc.customer_id AS guarantor_customer_id,
       gc.customer_name AS guarantor_name,
       bc.customer_name AS borrower_name,
       l.loan_id
FROM guarantors g
INNER JOIN customers gc ON gc.customer_id = g.guarantor_customer_id
INNER JOIN loans l ON l.loan_id = g.loan_id
INNER JOIN customers bc ON bc.customer_id = l.customer_id
INNER JOIN loans own_loan ON own_loan.customer_id = gc.customer_id
ORDER BY gc.customer_id;

-- QUERY 4: Branches with no loans.
-- LEFT JOIN preserves all branches; a NULL loan_id identifies a branch without loans.
SELECT b.branch_id, b.branch_name, b.city
FROM branches b
LEFT JOIN loans l ON l.branch_id = b.branch_id
WHERE l.loan_id IS NULL;

-- QUERY 5: Customers whose total loan exposure exceeds their branch average (uncorrelated subquery).
-- The derived table calculates one average exposure per branch; the outer query compares customers
-- against the average for their branch.
SELECT c.customer_id, c.customer_name, b.branch_name,
       SUM(l.outstanding_amount) AS customer_total_exposure,
       ba.branch_average_exposure
FROM customers c
INNER JOIN loans l ON l.customer_id = c.customer_id
INNER JOIN branches b ON b.branch_id = l.branch_id
INNER JOIN (
    SELECT branch_id, AVG(customer_exposure) AS branch_average_exposure
    FROM (
        SELECT branch_id, customer_id, SUM(outstanding_amount) AS customer_exposure
        FROM loans
        GROUP BY branch_id, customer_id
    ) AS customer_branch_totals
    GROUP BY branch_id
) ba ON ba.branch_id = l.branch_id
GROUP BY c.customer_id, c.customer_name, b.branch_id, b.branch_name,
         ba.branch_average_exposure
HAVING SUM(l.outstanding_amount) > ba.branch_average_exposure
ORDER BY b.branch_name, customer_total_exposure DESC;

-- QUERY 6: Customers whose total loan exposure exceeds their branch average (correlated subquery).
-- The inner AVG is recalculated for the branch associated with the current outer loan row.
SELECT c.customer_id, c.customer_name, b.branch_name,
       SUM(l.outstanding_amount) AS customer_total_exposure
FROM customers c
INNER JOIN loans l ON l.customer_id = c.customer_id
INNER JOIN branches b ON b.branch_id = l.branch_id
GROUP BY c.customer_id, c.customer_name, b.branch_id, b.branch_name
HAVING SUM(l.outstanding_amount) > (
    SELECT AVG(
        (SELECT SUM(l3.outstanding_amount)
         FROM loans l3
         WHERE l3.customer_id = c2.customer_id
           AND l3.branch_id = l.branch_id)
    )
    FROM customers c2
    WHERE EXISTS (
        SELECT 1
        FROM loans l4
        WHERE l4.customer_id = c2.customer_id
          AND l4.branch_id = l.branch_id
    )
)
ORDER BY b.branch_name, customer_total_exposure DESC;

-- QUERY 7: Customers with a loan but no repayment in the last 60 days (NOT EXISTS).
-- NOT EXISTS safely checks the absence of a recent repayment without NOT IN's NULL issue.
SELECT DISTINCT c.customer_id, c.customer_name, l.loan_id
FROM customers c
INNER JOIN loans l ON l.customer_id = c.customer_id
WHERE NOT EXISTS (
    SELECT 1
    FROM repayments r
    WHERE r.loan_id = l.loan_id
      AND r.repayment_date >= DATE_SUB(CURDATE(), INTERVAL 60 DAY)
);

-- QUERY 8: Branches whose highest loan is greater than the average of all branch maximums.
-- Nested subqueries first calculate each branch's maximum loan, then the average of those maxima.
SELECT b.branch_id, b.branch_name,
       MAX(l.principal_amount) AS branch_highest_loan
FROM branches b
INNER JOIN loans l ON l.branch_id = b.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.principal_amount) > (
    SELECT AVG(branch_maximum)
    FROM (
        SELECT MAX(principal_amount) AS branch_maximum
        FROM loans
        GROUP BY branch_id
    ) AS branch_maxima
)
ORDER BY branch_highest_loan DESC;

-- QUERY 9: Total outstanding loan exposure by branch.
SELECT b.branch_name,
       COUNT(l.loan_id) AS number_of_loans,
       ROUND(SUM(l.outstanding_amount), 2) AS total_outstanding
FROM branches b
LEFT JOIN loans l ON l.branch_id = b.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_outstanding DESC;

-- QUERY 10: Repayment summary for each loan, including loans with no repayments.
SELECT l.loan_id, c.customer_name,
       COUNT(r.repayment_id) AS repayment_count,
       COALESCE(SUM(r.amount), 0) AS total_repaid
FROM loans l
INNER JOIN customers c ON c.customer_id = l.customer_id
LEFT JOIN repayments r ON r.loan_id = l.loan_id
GROUP BY l.loan_id, c.customer_name
ORDER BY l.loan_id;

-- Additional verification: correlated and uncorrelated query execution plans.
EXPLAIN
SELECT l.loan_id, l.outstanding_amount
FROM loans l
WHERE l.outstanding_amount > (
    SELECT AVG(l2.outstanding_amount)
    FROM loans l2
    WHERE l2.branch_id = l.branch_id
);

EXPLAIN
SELECT l.loan_id, l.outstanding_amount
FROM loans l
INNER JOIN (
    SELECT branch_id, AVG(outstanding_amount) AS branch_avg
    FROM loans
    GROUP BY branch_id
) ba ON ba.branch_id = l.branch_id
WHERE l.outstanding_amount > ba.branch_avg;
