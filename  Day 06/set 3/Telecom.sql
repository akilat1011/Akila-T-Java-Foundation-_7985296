CREATE DATABASE IF NOT EXISTS TelecomDB;
USE TelecomDB;

DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS call_records;
DROP TABLE IF EXISTS subscribers;
DROP TABLE IF EXISTS plans;

CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(80) NOT NULL,
    monthly_charge DECIMAL(10,2) NOT NULL,
    data_limit_gb DECIMAL(8,2) NOT NULL
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(100) NOT NULL,
    circle VARCHAR(50) NOT NULL,
    plan_id INT NOT NULL,
    activation_date DATE NOT NULL,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

CREATE TABLE call_records (
    call_id INT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    call_date DATE NOT NULL,
    call_minutes DECIMAL(8,2) NOT NULL,
    data_used_gb DECIMAL(8,2) NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    invoice_number VARCHAR(30) NOT NULL,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

INSERT INTO plans VALUES
(1, 'Basic', 299.00, 2.00),
(2, 'Smart', 499.00, 5.00),
(3, 'Premium', 799.00, 10.00),
(4, 'Unlimited', 999.00, 20.00);

INSERT INTO subscribers VALUES
(101, 'Arun Kumar', 'Chennai', 1, '2025-01-10'),
(102, 'Priya Sharma', 'Coimbatore', 2, '2025-02-15'),
(103, 'Karthik Raj', 'Chennai', 3, '2025-03-20'),
(104, 'Meena Devi', 'Madurai', 1, '2025-04-05'),
(105, 'Rahul Verma', 'Coimbatore', 4, '2025-05-12'),
(106, 'Divya S', 'Trichy', 2, '2025-06-18'),
(107, 'Vijay Anand', 'Chennai', 3, '2025-07-22'),
(108, 'Nisha R', 'Madurai', 4, '2025-08-09'),
(109, 'Sanjay P', 'Trichy', 1, '2025-09-14'),
(110, 'Asha M', 'Coimbatore', 2, '2025-10-01'),
(111, 'Farah Khan', 'Madurai', 3, '2025-11-11'),
(112, 'Ravi K', 'Trichy', 1, '2025-12-01');

INSERT INTO call_records VALUES
(1,101,'2026-11-02',35.5,1.2),
(2,101,'2026-11-12',42.0,1.1),
(3,102,'2026-11-03',55.0,3.0),
(4,102,'2026-11-18',28.5,2.8),
(5,103,'2026-11-05',80.0,6.5),
(6,103,'2026-11-20',65.0,5.0),
(7,104,'2026-11-08',22.0,1.0),
(8,105,'2026-11-09',95.0,12.0),
(9,105,'2026-11-21',88.0,11.0),
(10,106,'2026-11-10',40.0,2.5),
(11,107,'2026-11-14',72.0,7.0),
(12,108,'2026-11-16',110.0,15.0),
(13,109,'2026-11-17',18.0,NULL),
(14,110,'2026-11-19',33.0,2.0),
(15,111,'2026-12-02',60.0,8.0),
(16,112,'2026-12-04',25.0,NULL);

INSERT INTO invoices VALUES
(1,101,'INV-2026-001','2026-10-01','2026-10-16',299.00,'Paid'),
(2,102,'INV-2026-002','2026-10-05','2026-10-20',499.00,'Unpaid'),
(3,103,'INV-2026-003','2026-10-08','2026-10-23',799.00,'Paid'),
(4,104,'INV-2026-004','2026-11-01','2026-11-16',299.00,'Unpaid'),
(5,105,'INV-2026-005','2026-11-03','2026-11-18',999.00,'Unpaid'),
(6,106,'INV-2026-006','2026-11-07','2026-11-22',499.00,'Paid'),
(7,107,'INV-2026-007','2026-11-10','2026-11-25',799.00,'Unpaid'),
(8,108,'INV-2026-008','2026-11-12','2026-11-27',999.00,'Paid'),
(9,109,'INV-2026-009','2026-12-01','2026-12-16',299.00,'Unpaid'),
(10,110,'INV-2026-010','2026-12-03','2026-12-18',499.00,'Paid'),
(11,111,'INV-2026-011','2026-12-05','2026-12-20',799.00,'Unpaid');

-- QUERY 1: Total call minutes per plan
SELECT p.plan_name,
       ROUND(SUM(cr.call_minutes), 2) AS total_call_minutes
FROM plans p
JOIN subscribers s ON s.plan_id = p.plan_id
JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_call_minutes DESC;

-- QUERY 2: Subscribers exceeding their plan data limit
SELECT s.subscriber_id, s.subscriber_name, p.plan_name,
       p.data_limit_gb,
       ROUND(SUM(IFNULL(cr.data_used_gb, 0)), 2) AS total_data_used_gb
FROM subscribers s
JOIN plans p ON p.plan_id = s.plan_id
JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, p.plan_name, p.data_limit_gb
HAVING SUM(IFNULL(cr.data_used_gb, 0)) > p.data_limit_gb
ORDER BY total_data_used_gb DESC;

-- QUERY 3: Month-wise invoice revenue
SELECT DATE_FORMAT(invoice_date, '%Y-%m') AS invoice_month,
       ROUND(SUM(amount), 2) AS monthly_revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY invoice_month;

-- QUERY 4: Invoices overdue by more than 15 days
SELECT invoice_number,
       CONCAT('Subscriber ID: ', subscriber_id) AS subscriber,
       DATE_FORMAT(due_date, '%d-%b-%Y') AS due_date,
       DATEDIFF(CURDATE(), due_date) AS overdue_days,
       ROUND(amount, 2) AS invoice_amount,
       UPPER(payment_status) AS payment_status
FROM invoices
WHERE payment_status = 'Unpaid'
  AND DATEDIFF(CURDATE(), due_date) > 15
ORDER BY overdue_days DESC;

-- QUERY 5: Subscribers with no usage (LEFT JOIN)
SELECT s.subscriber_id, UPPER(s.subscriber_name) AS subscriber_name,
       s.circle
FROM subscribers s
LEFT JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
WHERE cr.call_id IS NULL;

-- QUERY 6: Average revenue per user (ARPU) by circle
SELECT s.circle,
       COUNT(DISTINCT s.subscriber_id) AS subscriber_count,
       ROUND(SUM(i.amount) / COUNT(DISTINCT s.subscriber_id), 2) AS arpu
FROM subscribers s
JOIN invoices i ON i.subscriber_id = s.subscriber_id
GROUP BY s.circle
ORDER BY arpu DESC;

-- QUERY 7: Plan popularity
SELECT p.plan_name,
       COUNT(s.subscriber_id) AS subscriber_count
FROM plans p
LEFT JOIN subscribers s ON s.plan_id = p.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY subscriber_count DESC, p.plan_name;

-- QUERY 8: Top 10 data consumers
SELECT s.subscriber_name, s.circle, p.plan_name,
       ROUND(SUM(IFNULL(cr.data_used_gb, 0)), 2) AS total_data_used_gb
FROM subscribers s
JOIN plans p ON p.plan_id = s.plan_id
LEFT JOIN call_records cr ON cr.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, s.circle, p.plan_name
ORDER BY total_data_used_gb DESC
LIMIT 10;

-- Additional task: Revenue per plan and circle using JOIN + GROUP BY + aggregate
SELECT p.plan_name, s.circle,
       COUNT(DISTINCT s.subscriber_id) AS subscribers,
       ROUND(SUM(i.amount), 2) AS total_revenue
FROM plans p
JOIN subscribers s ON s.plan_id = p.plan_id
JOIN invoices i ON i.subscriber_id = s.subscriber_id
GROUP BY p.plan_id, p.plan_name, s.circle
ORDER BY p.plan_name, total_revenue DESC;

-- NULL demonstration: SUM and AVG ignore NULL values; IFNULL/COALESCE replace NULL.
SELECT COUNT(*) AS total_call_rows,
       COUNT(data_used_gb) AS rows_with_data_value,
       SUM(data_used_gb) AS sum_ignoring_null,
       AVG(data_used_gb) AS average_ignoring_null,
       SUM(IFNULL(data_used_gb, 0)) AS sum_treating_null_as_zero,
       AVG(COALESCE(data_used_gb, 0)) AS average_treating_null_as_zero
FROM call_records;

-- Invoice number formatting and due-date status
SELECT CONCAT('TEL-', SUBSTRING(invoice_number, 5)) AS formatted_invoice_number,
       DATE_FORMAT(due_date, '%d-%b-%Y') AS due_date,
       CASE
           WHEN payment_status = 'Paid' THEN 'Paid'
           WHEN due_date < CURDATE() THEN 'Overdue'
           ELSE 'Due'
       END AS due_date_status
FROM invoices
ORDER BY invoice_id;
