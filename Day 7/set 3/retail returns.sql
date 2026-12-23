CREATE DATABASE IF NOT EXISTS RetailReturnsDB;
USE RetailReturnsDB;

DROP TABLE IF EXISTS refunds;
DROP TABLE IF EXISTS returns;
DROP TABLE IF EXISTS sale_items;
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS stores;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(60) NOT NULL
);

CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100) NOT NULL,
    region VARCHAR(60) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    manager_id INT NULL,
    store_id INT NOT NULL,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    store_id INT NOT NULL,
    sale_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

CREATE TABLE sale_items (
    sale_item_id INT PRIMARY KEY,
    sale_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    sale_item_id INT NOT NULL,
    return_date DATE NOT NULL,
    return_quantity INT NOT NULL,
    return_reason VARCHAR(120),
    FOREIGN KEY (sale_item_id) REFERENCES sale_items(sale_item_id)
);

CREATE TABLE refunds (
    refund_id INT PRIMARY KEY,
    return_id INT NOT NULL,
    refund_date DATE NOT NULL,
    refund_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (return_id) REFERENCES returns(return_id)
);

INSERT INTO customers VALUES
(1,'Apex Stores','Chennai'),(2,'Bright Mart','Coimbatore'),
(3,'City Wholesale','Madurai'),(4,'Delta Traders','Trichy'),
(5,'Evergreen Retail','Salem'),(6,'Future Supplies','Erode');

INSERT INTO products VALUES
(1,'Wireless Mouse','Electronics'),(2,'Keyboard','Electronics'),
(3,'Office Chair','Furniture'),(4,'Desk Lamp','Home'),
(5,'Water Bottle','Lifestyle'),(6,'Monitor','Electronics');

INSERT INTO stores VALUES
(1,'Chennai Central','North'),(2,'Coimbatore Plaza','West'),
(3,'Madurai Market','South'),(4,'Salem Point','West'),
(5,'Trichy Square','South');

INSERT INTO employees VALUES
(101,'Ravi Kumar',NULL,1),
(102,'Priya Menon',101,1),
(103,'Arun Raj',101,2),
(104,'Divya S',103,2),
(105,'Karthik M',NULL,3),
(106,'Nisha R',105,3),
(107,'Meena Devi',NULL,4),
(108,'Vijay Anand',107,5);

INSERT INTO sales VALUES
(1001,1,1,'2026-10-01',2500.00),
(1002,2,2,'2026-10-03',1800.00),
(1003,3,3,'2026-10-05',3200.00),
(1004,4,4,'2026-10-08',1500.00),
(1005,5,2,'2026-10-10',2800.00),
(1006,1,5,'2026-10-12',2100.00),
(1007,6,1,'2026-10-15',3600.00),
(1008,2,3,'2026-10-18',1900.00),
(1009,3,4,'2026-10-20',2400.00),
(1010,4,5,'2026-10-22',1700.00),
(1011,5,1,'2026-11-01',4000.00),
(1012,6,2,'2026-11-05',2300.00);

INSERT INTO sale_items VALUES
(1,1001,1,2,500.00),(2,1001,2,1,1500.00),
(3,1002,3,1,1800.00),(4,1003,6,2,1600.00),
(5,1004,4,3,500.00),(6,1005,1,2,500.00),
(7,1005,5,6,300.00),(8,1006,2,1,1500.00),
(9,1007,6,2,1600.00),(10,1008,3,1,1900.00),
(11,1009,4,2,1200.00),(12,1010,5,4,425.00),
(13,1011,1,4,500.00),(14,1012,2,2,1150.00);

INSERT INTO returns VALUES
(1,1,'2026-10-06',1,'Defective item'),
(2,3,'2026-10-10',1,'Damaged'),
(3,4,'2026-10-12',1,'Wrong item'),
(4,6,'2026-10-16',1,'Customer changed mind'),
(5,8,'2026-10-20',1,'Defective item'),
(6,9,'2026-10-22',1,'Damaged'),
(7,11,'2026-10-25',1,'Wrong item'),
(8,13,'2026-11-06',1,'Defective item'),
(9,14,'2026-11-10',1,'Customer changed mind');

INSERT INTO refunds VALUES
(1,1,'2026-10-08',500.00),
(2,2,'2026-10-12',1800.00),
(3,3,'2026-10-14',1600.00),
(4,5,'2026-10-22',1500.00),
(5,6,'2026-10-24',1600.00),
(6,8,'2026-11-08',500.00);
-- Returns 4, 7 and 9 intentionally have no refund.

-- QUERY 1: Products with a return rate above 10 percent.
-- Return rate is returned quantity divided by sold quantity.
SELECT p.product_id, p.product_name,
       SUM(si.quantity) AS units_sold,
       COALESCE(SUM(r.return_quantity),0) AS units_returned,
       ROUND(100.0 * COALESCE(SUM(r.return_quantity),0) / SUM(si.quantity), 2) AS return_rate_percent
FROM products p
JOIN sale_items si ON si.product_id = p.product_id
LEFT JOIN returns r ON r.sale_item_id = si.sale_item_id
GROUP BY p.product_id, p.product_name
HAVING 100.0 * COALESCE(SUM(r.return_quantity),0) / SUM(si.quantity) > 10
ORDER BY return_rate_percent DESC;

-- QUERY 2: Customers with returns but no refund.
SELECT DISTINCT c.customer_id, c.customer_name, r.return_id, r.return_date
FROM customers c
JOIN sales s ON s.customer_id = c.customer_id
JOIN sale_items si ON si.sale_id = s.sale_id
JOIN returns r ON r.sale_item_id = si.sale_item_id
LEFT JOIN refunds f ON f.return_id = r.return_id
WHERE f.refund_id IS NULL;

-- QUERY 3: Stores with the highest total refund value.
SELECT st.store_id, st.store_name,
       ROUND(SUM(f.refund_amount),2) AS total_refund_value
FROM stores st
JOIN sales s ON s.store_id = st.store_id
JOIN sale_items si ON si.sale_id = s.sale_id
JOIN returns r ON r.sale_item_id = si.sale_item_id
JOIN refunds f ON f.return_id = r.return_id
GROUP BY st.store_id, st.store_name
HAVING SUM(f.refund_amount) = (
    SELECT MAX(store_refund_total)
    FROM (
        SELECT SUM(f2.refund_amount) AS store_refund_total
        FROM sales s2
        JOIN sale_items si2 ON si2.sale_id = s2.sale_id
        JOIN returns r2 ON r2.sale_item_id = si2.sale_item_id
        JOIN refunds f2 ON f2.return_id = r2.return_id
        GROUP BY s2.store_id
    ) AS store_totals
);

-- QUERY 4: Employees and their managers (self join).
SELECT e.employee_name AS employee,
       COALESCE(m.employee_name,'No Manager') AS manager,
       st.store_name
FROM employees e
LEFT JOIN employees m ON m.employee_id = e.manager_id
JOIN stores st ON st.store_id = e.store_id
ORDER BY e.employee_id;

-- QUERY 5: Stores with no returns.
SELECT st.store_id, st.store_name
FROM stores st
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    JOIN sale_items si ON si.sale_id = s.sale_id
    JOIN returns r ON r.sale_item_id = si.sale_item_id
    WHERE s.store_id = st.store_id
);

-- QUERY 6: Monthly refund totals.
SELECT DATE_FORMAT(f.refund_date,'%Y-%m') AS refund_month,
       ROUND(SUM(f.refund_amount),2) AS monthly_refund_total
FROM refunds f
GROUP BY DATE_FORMAT(f.refund_date,'%Y-%m')
ORDER BY refund_month;

-- QUERY 7: Return count and refund total by product category.
SELECT p.category,
       COUNT(DISTINCT r.return_id) AS number_of_returns,
       COALESCE(SUM(f.refund_amount),0) AS total_refund_amount
FROM products p
JOIN sale_items si ON si.product_id = p.product_id
LEFT JOIN returns r ON r.sale_item_id = si.sale_item_id
LEFT JOIN refunds f ON f.return_id = r.return_id
GROUP BY p.category
ORDER BY total_refund_amount DESC;

-- QUERY 8: Customers with more than one returned item.
SELECT c.customer_id, c.customer_name,
       COUNT(r.return_id) AS return_count
FROM customers c
JOIN sales s ON s.customer_id = c.customer_id
JOIN sale_items si ON si.sale_id = s.sale_id
JOIN returns r ON r.sale_item_id = si.sale_item_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(r.return_id) > 1;

-- QUERY 9: Return details with product, store and customer.
SELECT r.return_id, p.product_name, c.customer_name, st.store_name,
       r.return_date, r.return_quantity, r.return_reason
FROM returns r
JOIN sale_items si ON si.sale_item_id = r.sale_item_id
JOIN products p ON p.product_id = si.product_id
JOIN sales s ON s.sale_id = si.sale_id
JOIN customers c ON c.customer_id = s.customer_id
JOIN stores st ON st.store_id = s.store_id
ORDER BY r.return_date;

-- QUERY 10: Refunds greater than the average refund amount in their region.
SELECT st.store_name, st.region, f.refund_id, f.refund_amount
FROM refunds f
JOIN returns r ON r.return_id = f.return_id
JOIN sale_items si ON si.sale_item_id = r.sale_item_id
JOIN sales s ON s.sale_id = si.sale_id
JOIN stores st ON st.store_id = s.store_id
WHERE f.refund_amount > (
    SELECT AVG(f2.refund_amount)
    FROM refunds f2
    JOIN returns r2 ON r2.return_id = f2.return_id
    JOIN sale_items si2 ON si2.sale_item_id = r2.sale_item_id
    JOIN sales s2 ON s2.sale_id = si2.sale_id
    JOIN stores st2 ON st2.store_id = s2.store_id
    WHERE st2.region = st.region
);

-- NULL pitfall demonstration: NOT IN can return no rows if the subquery contains NULL.
-- This example deliberately adds a NULL customer_id to a derived set using UNION ALL.
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE c.customer_id NOT IN (
    SELECT s.customer_id FROM sales s
    UNION ALL
    SELECT NULL
);
-- Correct version: NOT EXISTS is not affected by a NULL in the subquery result.
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.customer_id = c.customer_id
);

-- ANY: refunds greater than ANY refund in another store in the same region.
SELECT st.store_name, st.region, f.refund_amount
FROM refunds f
JOIN returns r ON r.return_id = f.return_id
JOIN sale_items si ON si.sale_item_id = r.sale_item_id
JOIN sales s ON s.sale_id = si.sale_id
JOIN stores st ON st.store_id = s.store_id
WHERE f.refund_amount > ANY (
    SELECT f2.refund_amount
    FROM refunds f2
    JOIN returns r2 ON r2.return_id = f2.return_id
    JOIN sale_items si2 ON si2.sale_item_id = r2.sale_item_id
    JOIN sales s2 ON s2.sale_id = si2.sale_id
    JOIN stores st2 ON st2.store_id = s2.store_id
    WHERE st2.region = st.region
      AND st2.store_id <> st.store_id
);

-- ALL: refunds greater than ALL refunds in other stores in the same region.
SELECT st.store_name, st.region, f.refund_amount
FROM refunds f
JOIN returns r ON r.return_id = f.return_id
JOIN sale_items si ON si.sale_item_id = r.sale_item_id
JOIN sales s ON s.sale_id = si.sale_id
JOIN stores st ON st.store_id = s.store_id
WHERE f.refund_amount > ALL (
    SELECT f2.refund_amount
    FROM refunds f2
    JOIN returns r2 ON r2.return_id = f2.return_id
    JOIN sale_items si2 ON si2.sale_item_id = r2.sale_item_id
    JOIN sales s2 ON s2.sale_id = si2.sale_id
    JOIN stores st2 ON st2.store_id = s2.store_id
    WHERE st2.region = st.region
      AND st2.store_id <> st.store_id
);

-- NESTED SUBQUERY 1: Stores whose total refunds exceed the average store refund total.
SELECT st.store_id, st.store_name, SUM(f.refund_amount) AS store_refund_total
FROM stores st
JOIN sales s ON s.store_id = st.store_id
JOIN sale_items si ON si.sale_id = s.sale_id
JOIN returns r ON r.sale_item_id = si.sale_item_id
JOIN refunds f ON f.return_id = r.return_id
GROUP BY st.store_id, st.store_name
HAVING SUM(f.refund_amount) > (
    SELECT AVG(store_total)
    FROM (
        SELECT SUM(f2.refund_amount) AS store_total
        FROM sales s2
        JOIN sale_items si2 ON si2.sale_id = s2.sale_id
        JOIN returns r2 ON r2.sale_item_id = si2.sale_item_id
        JOIN refunds f2 ON f2.return_id = r2.return_id
        GROUP BY s2.store_id
    ) AS store_refund_totals
);

-- NESTED SUBQUERY 2: Products whose return count is above the average return count per product.
SELECT p.product_id, p.product_name, COUNT(r.return_id) AS return_count
FROM products p
JOIN sale_items si ON si.product_id = p.product_id
JOIN returns r ON r.sale_item_id = si.sale_item_id
GROUP BY p.product_id, p.product_name
HAVING COUNT(r.return_id) > (
    SELECT AVG(product_return_count)
    FROM (
        SELECT COUNT(r2.return_id) AS product_return_count
        FROM sale_items si2
        JOIN returns r2 ON r2.sale_item_id = si2.sale_item_id
        GROUP BY si2.product_id
    ) AS product_return_counts
);

-- Scalability note for 100x data volume:
-- Add indexes on foreign keys and common filters: sales(customer_id, store_id, sale_date),
-- sale_items(sale_id, product_id), returns(sale_item_id, return_date),
-- refunds(return_id, refund_date), employees(manager_id), and stores(region).
-- Avoid wrapping indexed date columns in functions in WHERE predicates where possible.
-- Review EXPLAIN ANALYZE, keep statistics current, and aggregate large transaction sets
-- before joining when that reduces intermediate row counts.
-- Paginate detailed return records and consider monthly summary tables for recurring reports.

-- EXPLAIN output for nested query examples:
EXPLAIN
SELECT st.store_id, st.store_name, SUM(f.refund_amount) AS store_refund_total
FROM stores st
JOIN sales s ON s.store_id = st.store_id
JOIN sale_items si ON si.sale_id = s.sale_id
JOIN returns r ON r.sale_item_id = si.sale_item_id
JOIN refunds f ON f.return_id = r.return_id
GROUP BY st.store_id, st.store_name
HAVING SUM(f.refund_amount) > (
    SELECT AVG(store_total)
    FROM (
        SELECT SUM(f2.refund_amount) AS store_total
        FROM sales s2
        JOIN sale_items si2 ON si2.sale_id = s2.sale_id
        JOIN returns r2 ON r2.sale_item_id = si2.sale_item_id
        JOIN refunds f2 ON f2.return_id = r2.return_id
        GROUP BY s2.store_id
    ) AS store_refund_totals
);
