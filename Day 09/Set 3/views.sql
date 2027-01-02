CREATE DATABASE IF NOT EXISTS telecom_processing;
USE telecom_processing;

CREATE TABLE plans (
    plan_id INT PRIMARY KEY AUTO_INCREMENT,
    plan_name VARCHAR(100) NOT NULL,
    plan_type VARCHAR(20) NOT NULL,
    recharge_amount DECIMAL(10,2) NOT NULL,
    validity_days INT NOT NULL,
    CHECK (recharge_amount > 0),
    CHECK (validity_days > 0)
);

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_name VARCHAR(100) NOT NULL,
    mobile_number VARCHAR(15) UNIQUE,
    aadhaar_number VARCHAR(12),
    subscriber_type VARCHAR(20) NOT NULL,
    balance DECIMAL(12,2) DEFAULT 0,
    validity_date DATE NOT NULL,
    plan_id INT,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id),
    CHECK (balance >= 0)
);

CREATE TABLE recharge_history (
    recharge_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    plan_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    recharge_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (subscriber_id)
    REFERENCES subscribers(subscriber_id),
    FOREIGN KEY (plan_id)
    REFERENCES plans(plan_id)
);

CREATE TABLE notifications (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    message VARCHAR(200),
    notification_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (subscriber_id)
    REFERENCES subscribers(subscriber_id)
);

INSERT INTO plans
(plan_name, plan_type, recharge_amount, validity_days)
VALUES
('Basic Plan', 'PREPAID', 199, 28),
('Standard Plan', 'PREPAID', 299, 30),
('Premium Plan', 'PREPAID', 499, 56),
('Monthly Plan', 'POSTPAID', 599, 30);

INSERT INTO subscribers
(subscriber_name, mobile_number, aadhaar_number,
subscriber_type, balance, validity_date, plan_id)
VALUES
('Arun', '9000000001', '000000000001',
'PREPAID', 25, CURDATE() + INTERVAL 10 DAY, 1),

('Priya', '9000000002', '000000000002',
'PREPAID', 100, CURDATE() + INTERVAL 20 DAY, 2),

('Kumar', '9000000003', '000000000003',
'PREPAID', 15, CURDATE() + INTERVAL 5 DAY, 1),

('Divya', '9000000004', '000000000004',
'POSTPAID', 20, CURDATE() + INTERVAL 30 DAY, 4),

('Rahul', '9000000005', '000000000005',
'PREPAID', 40, CURDATE() + INTERVAL 15 DAY, 3);

INSERT INTO recharge_history
(subscriber_id, plan_id, amount)
VALUES
(1, 1, 199),
(2, 2, 299),
(3, 1, 199),
(5, 3, 499);

CREATE OR REPLACE VIEW vw_prepaid_subscribers AS
SELECT
    s.subscriber_id,
    s.subscriber_name,
    s.subscriber_type,
    s.balance,
    s.validity_date,
    p.plan_name
FROM subscribers s
JOIN plans p
ON s.plan_id = p.plan_id
WHERE s.subscriber_type = 'PREPAID';

SELECT * FROM vw_prepaid_subscribers;

CREATE OR REPLACE VIEW vw_recharge_summary AS
SELECT
    r.recharge_id,
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    r.amount,
    r.recharge_date
FROM recharge_history r
JOIN subscribers s
ON r.subscriber_id = s.subscriber_id
JOIN plans p
ON r.plan_id = p.plan_id
WHERE s.subscriber_type = 'PREPAID';

SELECT * FROM vw_recharge_summary;
