CREATE DATABASE IF NOT EXISTS retail_fulfilment;
USE retail_fulfilment;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    cost_price DECIMAL(10,2) NOT NULL,
    selling_price DECIMAL(10,2) NOT NULL,
    supplier VARCHAR(100),
    stock_quantity INT NOT NULL,
    CHECK (stock_quantity >= 0)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'PENDING'
);

CREATE TABLE order_lines (
    line_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    CHECK (quantity > 0)
);

CREATE TABLE follow_ups (
    followup_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL UNIQUE,
    followup_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    remarks VARCHAR(200),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO products
(product_name, cost_price, selling_price, supplier, stock_quantity)
VALUES
('Laptop', 35000, 45000, 'Supplier A', 20),
('Mouse', 300, 500, 'Supplier B', 8),
('Keyboard', 700, 1200, 'Supplier C', 15),
('Monitor', 8000, 12000, 'Supplier D', 5),
('Headphones', 500, 1000, 'Supplier E', 4);

INSERT INTO orders (customer_name, order_date, status)
VALUES
('Arun', NOW() - INTERVAL 5 DAY, 'PENDING'),
('Priya', NOW() - INTERVAL 4 DAY, 'PENDING'),
('Kumar', NOW(), 'COMPLETED');

INSERT INTO order_lines
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 45000),
(2, 2, 2, 500),
(3, 3, 1, 1200);

CREATE OR REPLACE VIEW vw_order_summary AS
SELECT
    o.order_id,
    o.customer_name,
    o.order_date,
    o.status,
    p.product_name,
    ol.quantity,
    ol.unit_price,
    ol.quantity * ol.unit_price AS total_amount
FROM orders o
JOIN order_lines ol
ON o.order_id = ol.order_id
JOIN products p
ON ol.product_id = p.product_id;

SELECT * FROM vw_order_summary;

CREATE OR REPLACE VIEW vw_low_stock AS
SELECT
    product_id,
    product_name,
    selling_price,
    stock_quantity
FROM products
WHERE stock_quantity < 10
WITH CHECK OPTION;

SELECT * FROM vw_low_stock;

UPDATE vw_low_stock
SET stock_quantity = 7
WHERE product_id = 2;

SELECT * FROM vw_low_stock;

