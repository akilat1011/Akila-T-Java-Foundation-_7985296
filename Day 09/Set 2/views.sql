CREATE DATABASE IF NOT EXISTS insurance_processing;
USE insurance_processing;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15),
    aadhaar_number VARCHAR(12)
);

CREATE TABLE policies (
    policy_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    policy_type VARCHAR(50),
    premium DECIMAL(12,2) NOT NULL,
    due_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

CREATE TABLE claims (
    claim_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    claim_amount DECIMAL(12,2),
    claim_status VARCHAR(20),
    FOREIGN KEY (policy_id)
    REFERENCES policies(policy_id)
);

CREATE TABLE policy_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    action_type VARCHAR(30),
    old_premium DECIMAL(12,2),
    new_premium DECIMAL(12,2),
    action_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (policy_id)
    REFERENCES policies(policy_id)
);

INSERT INTO customers
(customer_name, email, phone, aadhaar_number)
VALUES
('Arun', 'arun@example.com', '9000000001', '000000000001'),
('Priya', 'priya@example.com', '9000000002', '000000000002'),
('Kumar', 'kumar@example.com', '9000000003', '000000000003'),
('Divya', 'divya@example.com', '9000000004', '000000000004'),
('Rahul', 'rahul@example.com', '9000000005', '000000000005');

INSERT INTO policies
(customer_id, policy_type, premium, due_date, status)
VALUES
(1, 'Health', 12000, CURDATE() + INTERVAL 10 DAY, 'ACTIVE'),
(2, 'Life', 15000, CURDATE() + INTERVAL 20 DAY, 'ACTIVE'),
(3, 'Vehicle', 8000, CURDATE() - INTERVAL 5 DAY, 'ACTIVE'),
(4, 'Health', 10000, CURDATE() - INTERVAL 10 DAY, 'ACTIVE'),
(5, 'Life', 20000, CURDATE() + INTERVAL 45 DAY, 'ACTIVE');

INSERT INTO claims
(policy_id, claim_amount, claim_status)
VALUES
(2, 5000, 'PENDING'),
(5, 3000, 'APPROVED');

CREATE OR REPLACE VIEW vw_policy_due AS
SELECT
    p.policy_id,
    c.customer_name,
    c.email,
    p.policy_type,
    p.premium,
    p.due_date,
    p.status,
    DATEDIFF(p.due_date, CURDATE()) AS days_remaining
FROM policies p
JOIN customers c
ON p.customer_id = c.customer_id
WHERE p.status = 'ACTIVE'
AND p.due_date BETWEEN CURDATE()
AND CURDATE() + INTERVAL 30 DAY;

SELECT * FROM vw_policy_due;
