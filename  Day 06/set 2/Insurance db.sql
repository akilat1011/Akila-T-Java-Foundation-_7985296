CREATE DATABASE IF NOT EXISTS InsuranceDB;
USE InsuranceDB;

-- Recreate the practice tables so this script can be run again safely.
DROP TABLE IF EXISTS claims;
DROP TABLE IF EXISTS policies;
DROP TABLE IF EXISTS agents;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    city VARCHAR(60)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL
);

CREATE TABLE agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(100) NOT NULL
);

CREATE TABLE policies (
    policy_id INT PRIMARY KEY,
    policy_number VARCHAR(30) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    agent_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    premium_amount DECIMAL(12,2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_policy_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_policy_product FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT fk_policy_agent FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);

CREATE TABLE claims (
    claim_id INT PRIMARY KEY,
    policy_id INT NOT NULL,
    claim_date DATE NOT NULL,
    claim_amount DECIMAL(12,2) NOT NULL,
    claim_status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_claim_policy FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);

INSERT INTO customers VALUES
(1, 'Arun Kumar', '1988-04-12', 'Coimbatore'),
(2, 'Priya Sharma', '1995-09-23', 'Chennai'),
(3, 'Karthik Raj', '1978-01-05', 'Madurai'),
(4, 'Meena Devi', '2001-06-17', 'Coimbatore'),
(5, 'Rahul Verma', '1968-11-30', 'Salem'),
(6, 'Divya S', '1990-02-14', 'Chennai'),
(7, 'Vijay Anand', '1982-08-09', 'Trichy'),
(8, 'Nisha R', '2004-12-01', 'Erode');

INSERT INTO products VALUES
(1, 'Health Insurance'),
(2, 'Life Insurance'),
(3, 'Vehicle Insurance'),
(4, 'Travel Insurance');

INSERT INTO agents VALUES
(1, 'Anand'), (2, 'Bharathi'), (3, 'Charan'), (4, 'Deepa'), (5, 'Ezhil'), (6, 'Farah');

-- End dates are relative to CURDATE() so the next-30-days report always has sample rows.
INSERT INTO policies VALUES
(101, 'POL-2026-1001', 1, 1, 1, DATE_SUB(CURDATE(), INTERVAL 1 YEAR), DATE_ADD(CURDATE(), INTERVAL 5 DAY), 18000.00, 'Active'),
(102, 'POL-2026-1002', 1, 2, 2, DATE_SUB(CURDATE(), INTERVAL 2 YEAR), DATE_ADD(CURDATE(), INTERVAL 20 DAY), 25000.00, 'Active'),
(103, 'POL-2026-1003', 2, 1, 1, DATE_SUB(CURDATE(), INTERVAL 8 MONTH), DATE_ADD(CURDATE(), INTERVAL 60 DAY), 15000.00, 'Active'),
(104, 'POL-2026-1004', 3, 3, 3, DATE_SUB(CURDATE(), INTERVAL 10 MONTH), DATE_ADD(CURDATE(), INTERVAL 12 DAY), 12000.00, 'Active'),
(105, 'POL-2026-1005', 4, 4, 4, DATE_SUB(CURDATE(), INTERVAL 5 MONTH), DATE_ADD(CURDATE(), INTERVAL 90 DAY), 8000.00, 'Active'),
(106, 'POL-2026-1006', 5, 1, 5, DATE_SUB(CURDATE(), INTERVAL 3 YEAR), DATE_SUB(CURDATE(), INTERVAL 10 DAY), 22000.00, 'Expired'),
(107, 'POL-2026-1007', 6, 2, 2, DATE_SUB(CURDATE(), INTERVAL 6 MONTH), DATE_ADD(CURDATE(), INTERVAL 25 DAY), 30000.00, 'Active'),
(108, 'POL-2026-1008', 7, 3, 6, DATE_SUB(CURDATE(), INTERVAL 4 MONTH), DATE_ADD(CURDATE(), INTERVAL 150 DAY), 14000.00, 'Active'),
(109, 'POL-2026-1009', 8, 4, 3, DATE_SUB(CURDATE(), INTERVAL 2 MONTH), DATE_ADD(CURDATE(), INTERVAL 18 DAY), 9000.00, 'Active'),
(110, 'POL-2026-1010', 2, 2, 4, DATE_SUB(CURDATE(), INTERVAL 1 YEAR), DATE_ADD(CURDATE(), INTERVAL 200 DAY), 27000.00, 'Active'),
(111, 'POL-2026-1011', 3, 1, 5, DATE_SUB(CURDATE(), INTERVAL 7 MONTH), DATE_ADD(CURDATE(), INTERVAL 300 DAY), 16000.00, 'Active'),
(112, 'POL-2026-1012', 6, 3, 6, DATE_SUB(CURDATE(), INTERVAL 1 YEAR), DATE_ADD(CURDATE(), INTERVAL 2 DAY), 11000.00, 'Active');

INSERT INTO claims VALUES
(501, 101, DATE_SUB(CURDATE(), INTERVAL 40 DAY), 5000.00, 'Approved'),
(502, 103, DATE_SUB(CURDATE(), INTERVAL 20 DAY), 3000.00, 'Pending'),
(503, 104, DATE_SUB(CURDATE(), INTERVAL 15 DAY), 7000.00, 'Approved'),
(504, 106, DATE_SUB(CURDATE(), INTERVAL 1 YEAR), 9000.00, 'Approved'),
(505, 107, DATE_SUB(CURDATE(), INTERVAL 5 DAY), 6000.00, 'Pending'),
(506, 110, DATE_SUB(CURDATE(), INTERVAL 60 DAY), 4000.00, 'Approved');

-- 1. Policies expiring in the next 30 days.
-- DATE_ADD defines the date window; DATEDIFF shows days remaining; SUBSTRING masks the policy number.
SELECT policy_id,
       CONCAT('Customer: ', c.customer_name) AS customer,
       CONCAT(SUBSTRING(p.policy_number, 1, 8), '****') AS masked_policy_number,
       p.end_date,
       DATEDIFF(p.end_date, CURDATE()) AS days_to_expiry
FROM policies p
INNER JOIN customers c ON p.customer_id = c.customer_id
WHERE p.status = 'Active'
  AND p.end_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY p.end_date;

-- 2. Total premium per product.
SELECT pr.product_name,
       COUNT(p.policy_id) AS number_of_policies,
       ROUND(SUM(p.premium_amount), 2) AS total_premium
FROM products pr
INNER JOIN policies p ON pr.product_id = p.product_id
GROUP BY pr.product_id, pr.product_name
ORDER BY total_premium DESC;

-- 3. Customers with more than one active policy (HAVING filters grouped results).
SELECT c.customer_id, UPPER(c.customer_name) AS customer_name,
       COUNT(p.policy_id) AS active_policy_count
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
WHERE p.status = 'Active'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1;

-- 4. Claim ratio per product = total claim amount / total premium * 100.
SELECT pr.product_name,
       ROUND(SUM(IFNULL(cl.claim_amount, 0)), 2) AS total_claim_amount,
       ROUND(SUM(p.premium_amount), 2) AS total_premium,
       ROUND(100 * SUM(IFNULL(cl.claim_amount, 0)) / NULLIF(SUM(p.premium_amount), 0), 2) AS claim_ratio_percent
FROM products pr
INNER JOIN policies p ON pr.product_id = p.product_id
LEFT JOIN claims cl ON p.policy_id = cl.policy_id
GROUP BY pr.product_id, pr.product_name
ORDER BY claim_ratio_percent DESC;

-- 5. Policies without claims (LEFT JOIN keeps policies with no matching claim).
SELECT p.policy_id, p.policy_number, c.customer_name, pr.product_name
FROM policies p
INNER JOIN customers c ON p.customer_id = c.customer_id
INNER JOIN products pr ON p.product_id = pr.product_id
LEFT JOIN claims cl ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;

-- 6. Average premium by customer age band.
SELECT CASE
           WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) < 25 THEN 'Below 25'
           WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) BETWEEN 25 AND 40 THEN '25-40'
           WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) BETWEEN 41 AND 60 THEN '41-60'
           ELSE 'Above 60'
       END AS age_band,
       ROUND(AVG(p.premium_amount), 2) AS average_premium,
       COUNT(p.policy_id) AS policy_count
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
GROUP BY age_band
ORDER BY MIN(TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()));

-- 7. Monthly new policies.
SELECT DATE_FORMAT(start_date, '%Y-%m') AS policy_month,
       COUNT(*) AS new_policy_count,
       ROUND(SUM(premium_amount), 2) AS premium_total
FROM policies
GROUP BY DATE_FORMAT(start_date, '%Y-%m')
ORDER BY policy_month;

-- 8. Top 5 agents by total premium.
SELECT a.agent_id, CONCAT('Agent: ', a.agent_name) AS agent,
       COUNT(p.policy_id) AS policies_sold,
       ROUND(SUM(p.premium_amount), 2) AS total_premium
FROM agents a
INNER JOIN policies p ON a.agent_id = p.agent_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC
LIMIT 5;


SELECT pr.product_name, a.agent_name
FROM products pr
CROSS JOIN agents a
ORDER BY pr.product_name, a.agent_name;


SELECT c.customer_name,
       COUNT(*) AS joined_rows,
       COUNT(p.policy_id) AS policy_count,
       SUM(p.premium_amount) AS premium_sum,
       AVG(p.premium_amount) AS average_premium,
       COALESCE(SUM(p.premium_amount), 0) AS premium_sum_with_zero
FROM customers c
LEFT JOIN policies p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;

