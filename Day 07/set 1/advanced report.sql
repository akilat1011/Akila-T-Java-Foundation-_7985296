
CREATE DATABASE IF NOT EXISTS LogisticsDB;
USE LogisticsDB;

DROP TABLE IF EXISTS delivery_events;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS carriers;
DROP TABLE IF EXISTS hubs;

CREATE TABLE hubs (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(80) NOT NULL,
    region VARCHAR(60) NOT NULL
);

CREATE TABLE carriers (
    carrier_id INT PRIMARY KEY,
    carrier_name VARCHAR(100) NOT NULL
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    supervisor_id INT NULL,
    FOREIGN KEY (supervisor_id) REFERENCES employees(employee_id)
);

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    carrier_id INT NOT NULL,
    origin_hub_id INT NOT NULL,
    destination_hub_id INT NOT NULL,
    employee_id INT NOT NULL,
    shipment_date DATE NOT NULL,
    expected_delivery_date DATE NOT NULL,
    actual_delivery_date DATE NULL,
    shipping_cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (carrier_id) REFERENCES carriers(carrier_id),
    FOREIGN KEY (origin_hub_id) REFERENCES hubs(hub_id),
    FOREIGN KEY (destination_hub_id) REFERENCES hubs(hub_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE delivery_events (
    event_id INT PRIMARY KEY,
    shipment_id INT NOT NULL,
    event_description VARCHAR(120) NOT NULL,
    event_date DATE NOT NULL,
    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
);

INSERT INTO hubs VALUES
(1, 'Chennai Central Hub', 'North Tamil Nadu'),
(2, 'Coimbatore Hub', 'West Tamil Nadu'),
(3, 'Madurai Hub', 'South Tamil Nadu'),
(4, 'Trichy Hub', 'Central Tamil Nadu');

INSERT INTO carriers VALUES
(1, 'FastTrack Logistics'),
(2, 'BlueDart Express'),
(3, 'SafeMove Transport');

INSERT INTO customers VALUES
(1, 'Apex Stores', 'Chennai'),
(2, 'Bright Mart', 'Coimbatore'),
(3, 'City Wholesale', 'Madurai'),
(4, 'Delta Traders', 'Trichy'),
(5, 'Evergreen Retail', 'Salem'),
(6, 'Future Supplies', 'Erode');

INSERT INTO employees VALUES
(101, 'Ravi Kumar', NULL),
(102, 'Priya Menon', 101),
(103, 'Arun Raj', 101),
(104, 'Divya S', 102),
(105, 'Karthik M', 102),
(106, 'Nisha R', 103);

INSERT INTO shipments VALUES
(1001,1,1,1,2,102,'2026-11-01','2026-11-04','2026-11-08',1250.00),
(1002,1,2,2,1,104,'2026-11-03','2026-11-06','2026-11-06',980.00),
(1003,1,1,1,3,103,'2026-11-05','2026-11-08','2026-11-12',1500.00),
(1004,1,3,3,4,105,'2026-11-07','2026-11-10','2026-11-10',1750.00),
(1005,2,2,2,3,104,'2026-11-09','2026-11-12','2026-11-16',1100.00),
(1006,2,1,1,4,106,'2026-11-11','2026-11-14','2026-11-15',1350.00),
(1007,3,3,3,1,105,'2026-11-13','2026-11-16','2026-11-20',2100.00),
(1008,3,2,2,4,104,'2026-11-15','2026-11-18','2026-11-18',900.00),
(1009,4,1,1,2,106,'2026-11-17','2026-11-20','2026-11-24',1450.00),
(1010,4,3,3,2,105,'2026-11-19','2026-11-22',NULL,1850.00),
(1011,5,2,2,1,102,'2026-11-21','2026-11-24','2026-11-25',1050.00),
(1012,5,1,1,3,103,'2026-11-23','2026-11-26','2026-11-26',1600.00);

INSERT INTO delivery_events VALUES
(1,1001,'Shipment picked up', '2026-11-01'),
(2,1001,'Shipment delayed at hub', '2026-11-06'),
(3,1002,'Delivered to destination', '2026-11-06'),
(4,1003,'Shipment delayed at hub', '2026-11-10'),
(5,1004,'Delivered to destination', '2026-11-10'),
(6,1005,'Shipment delayed at hub', '2026-11-14'),
(7,1007,'Shipment delayed at hub', '2026-11-18'),
(8,1010,'In transit', '2026-11-22');

-- QUERY 1: Shipments delayed by more than two days, with carrier names.
-- INNER JOIN is used because a shipment must have a matching carrier.
SELECT s.shipment_id, c.carrier_name,
       DATEDIFF(s.actual_delivery_date, s.expected_delivery_date) AS delay_days,
       s.shipping_cost
FROM shipments s
INNER JOIN carriers c ON c.carrier_id = s.carrier_id
WHERE s.actual_delivery_date IS NOT NULL
  AND DATEDIFF(s.actual_delivery_date, s.expected_delivery_date) > 2
ORDER BY delay_days DESC;

-- QUERY 2: Hubs with no outbound shipments.
-- LEFT JOIN keeps every hub; NULL on the shipment side means no outbound shipment.
SELECT h.hub_id, h.hub_name
FROM hubs h
LEFT JOIN shipments s ON s.origin_hub_id = h.hub_id
WHERE s.shipment_id IS NULL;

-- QUERY 3: Employees and their supervisors (self join).
-- LEFT JOIN also keeps employees who do not have a supervisor.
SELECT e.employee_name AS employee,
       COALESCE(m.employee_name, 'No Supervisor') AS supervisor
FROM employees e
LEFT JOIN employees m ON m.employee_id = e.supervisor_id
ORDER BY e.employee_id;

-- QUERY 4: All customers and their shipment details, including customers with no shipments.
-- RIGHT JOIN keeps every customer from the right-side table.
SELECT c.customer_id, c.customer_name, s.shipment_id, s.shipping_cost
FROM shipments s
RIGHT JOIN customers c ON c.customer_id = s.customer_id
ORDER BY c.customer_id, s.shipment_id;

-- QUERY 5: Customers who have shipped to every hub (NOT EXISTS / universal condition).
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM hubs h
    WHERE NOT EXISTS (
        SELECT 1
        FROM shipments s
        WHERE s.customer_id = c.customer_id
          AND s.destination_hub_id = h.hub_id
    )
);

-- QUERY 6: Carriers whose average delivery delay is above the overall average delay.
-- IN is used to select carriers having at least one completed shipment;
-- the scalar subquery calculates the overall average delay.
SELECT c.carrier_id, c.carrier_name,
       ROUND(AVG(DATEDIFF(s.actual_delivery_date, s.expected_delivery_date)), 2)
           AS carrier_average_delay
FROM carriers c
INNER JOIN shipments s ON s.carrier_id = c.carrier_id
WHERE s.actual_delivery_date IS NOT NULL
  AND c.carrier_id IN (
      SELECT s2.carrier_id
      FROM shipments s2
      WHERE s2.actual_delivery_date IS NOT NULL
  )
GROUP BY c.carrier_id, c.carrier_name
HAVING AVG(DATEDIFF(s.actual_delivery_date, s.expected_delivery_date)) >
       (SELECT AVG(DATEDIFF(actual_delivery_date, expected_delivery_date))
        FROM shipments
        WHERE actual_delivery_date IS NOT NULL);

-- QUERY 7: Customers who have at least one shipment (EXISTS).
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM shipments s
    WHERE s.customer_id = c.customer_id
);

-- QUERY 8: Shipments whose cost is greater than ANY shipment cost handled by carrier 2.
-- ANY means the cost must be greater than at least one value returned by the subquery.
SELECT shipment_id, carrier_id, shipping_cost
FROM shipments
WHERE shipping_cost > ANY (
    SELECT shipping_cost
    FROM shipments
    WHERE carrier_id = 2
)
ORDER BY shipping_cost DESC;

-- QUERY 9: Shipments whose cost is greater than ALL shipment costs handled by carrier 2.
-- ALL means the cost must be greater than every value returned by the subquery.
SELECT shipment_id, carrier_id, shipping_cost
FROM shipments
WHERE shipping_cost > ALL (
    SELECT shipping_cost
    FROM shipments
    WHERE carrier_id = 2
)
ORDER BY shipping_cost DESC;

-- QUERY 10: Nested subquery - second-highest distinct shipping cost per origin hub.
-- The inner correlated subquery counts distinct costs greater than the current cost.
SELECT h.hub_name, s.shipping_cost AS second_highest_shipping_cost
FROM hubs h
JOIN shipments s ON s.origin_hub_id = h.hub_id
WHERE 1 = (
    SELECT COUNT(DISTINCT s2.shipping_cost)
    FROM shipments s2
    WHERE s2.origin_hub_id = h.hub_id
      AND s2.shipping_cost > s.shipping_cost
)
ORDER BY h.hub_id;

-- REWRITE 1: Query 7 (EXISTS) rewritten using INNER JOIN.
-- JOIN version returns the same customers; DISTINCT removes duplicates.
SELECT DISTINCT c.customer_id, c.customer_name
FROM customers c
INNER JOIN shipments s ON s.customer_id = c.customer_id
ORDER BY c.customer_id;

-- REWRITE 2: Query 2 (LEFT JOIN anti-join) rewritten using NOT EXISTS.
SELECT h.hub_id, h.hub_name
FROM hubs h
WHERE NOT EXISTS (
    SELECT 1
    FROM shipments s
    WHERE s.origin_hub_id = h.hub_id
);

-- Comparison note:
-- EXISTS expresses a yes/no relationship and can stop after finding a match.
-- INNER JOIN is often more natural when columns from both tables are required.
-- The optimizer may produce similar plans; compare with EXPLAIN on the actual data.
-- No universal speed claim is made: indexes, row counts and MySQL's execution plan matter.

-- Additional demonstrations: IN and ALL are used above; EXISTS and ANY are used above.
-- Use EXPLAIN to inspect query plans for the two rewritten queries:
EXPLAIN
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1 FROM shipments s WHERE s.customer_id = c.customer_id
);

EXPLAIN
SELECT DISTINCT c.customer_id, c.customer_name
FROM customers c
INNER JOIN shipments s ON s.customer_id = c.customer_id;
