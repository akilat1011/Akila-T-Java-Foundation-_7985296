CREATE DATABASE IF NOT EXISTS RetailDB;
USE RetailDB;

DROP TABLE IF EXISTS OrderLines;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;

-- PRODUCTS TABLE
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    stock INT,
    price DECIMAL(10,2)
) ENGINE=InnoDB;

-- ORDERS TABLE
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2)
) ENGINE=InnoDB;

-- ORDER LINES TABLE
CREATE TABLE OrderLines (
    order_line_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
) ENGINE=InnoDB;

-- SAMPLE PRODUCTS
INSERT INTO Products VALUES
(301, 'Laptop', 'Electronics', 10, 50000),
(302, 'Mouse', 'Electronics', 20, 500),
(303, 'Keyboard', 'Electronics', 5, 1500),
(304, 'Chair', 'Furniture', 15, 4000),
(305, 'Table', 'Furniture', 8, 7000),
(306, 'Sofa', 'Furniture', 3, 20000);

-- TASK 1: ORDER RESERVATION TRANSACTION

DELIMITER //

CREATE PROCEDURE reserve_order(
    IN p_customer_id INT,
    IN p_product1 INT,
    IN p_qty1 INT,
    IN p_product2 INT,
    IN p_qty2 INT
)
BEGIN
    DECLARE stock1 INT;
    DECLARE stock2 INT;
    DECLARE price1 DECIMAL(10,2);
    DECLARE price2 DECIMAL(10,2);
    DECLARE new_order_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Validate quantities
    IF p_qty1 <= 0 OR p_qty2 <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be positive';
    END IF;

    -- Lock product rows
    SELECT stock, price
    INTO stock1, price1
    FROM Products
    WHERE product_id = p_product1
    FOR UPDATE;

    SELECT stock, price
    INTO stock2, price2
    FROM Products
    WHERE product_id = p_product2
    FOR UPDATE;

    -- Check stock availability
    IF stock1 < p_qty1 OR stock2 < p_qty2 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock. Order cancelled';
    END IF;

    -- Create order
    INSERT INTO Orders(customer_id, total_amount)
    VALUES (
        p_customer_id,
        (p_qty1 * price1) + (p_qty2 * price2)
    );

    SET new_order_id = LAST_INSERT_ID();

    -- Reduce stock
    UPDATE Products
    SET stock = stock - p_qty1
    WHERE product_id = p_product1;

    UPDATE Products
    SET stock = stock - p_qty2
    WHERE product_id = p_product2;

    -- Insert order lines
    INSERT INTO OrderLines
    (order_id, product_id, quantity, price)
    VALUES
    (new_order_id, p_product1, p_qty1, price1),
    (new_order_id, p_product2, p_qty2, price2);

    COMMIT;

    SELECT 'Order placed successfully' AS message,
           new_order_id AS order_id;
END//

DELIMITER ;

-- SUCCESSFUL ORDER
CALL reserve_order(1001, 301, 2, 302, 3);

-- VERIFY STOCK
SELECT * FROM Products;

-- VERIFY ORDERS
SELECT * FROM Orders;

SELECT * FROM OrderLines;


-- TASK 1: ROLLBACK WHEN STOCK IS INSUFFICIENT

-- Product 306 has only 3 units.
-- Requesting 10 units should fail.
-- The procedure automatically executes ROLLBACK.

CALL reserve_order(1002, 306, 10, 304, 1);

-- Verify that stock remains unchanged
SELECT * FROM Products WHERE product_id IN (304,306);

-- Verify that no failed order was created
SELECT * FROM Orders;
SELECT * FROM OrderLines;
