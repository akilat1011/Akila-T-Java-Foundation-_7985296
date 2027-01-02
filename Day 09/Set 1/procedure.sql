USE retail_fulfilment;

DROP PROCEDURE IF EXISTS sp_place_order;
DROP FUNCTION IF EXISTS fn_order_total_with_tax;

DELIMITER $$

CREATE PROCEDURE sp_place_order(
    IN p_customer_name VARCHAR(100),
    IN p_product_id INT,
    IN p_quantity INT,
    OUT p_order_number INT
)
BEGIN
    DECLARE v_stock INT DEFAULT NULL;
    DECLARE v_price DECIMAL(10,2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_order_number = NULL;
        RESIGNAL;
    END;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_stock = NULL;

    SET p_order_number = NULL;

    START TRANSACTION;

    IF p_customer_name IS NULL
       OR TRIM(p_customer_name) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Customer name is required';
    END IF;

    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    SELECT stock_quantity, selling_price
    INTO v_stock, v_price
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE;

    IF v_stock IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Product not found';
    END IF;

    IF v_stock < p_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock';
    END IF;

    INSERT INTO orders (customer_name, status)
    VALUES (p_customer_name, 'PENDING');

    SET p_order_number = LAST_INSERT_ID();

    INSERT INTO order_lines
    (order_id, product_id, quantity, unit_price)
    VALUES
    (p_order_number, p_product_id, p_quantity, v_price);

    UPDATE products
    SET stock_quantity = stock_quantity - p_quantity
    WHERE product_id = p_product_id;

    COMMIT;
END $$

CREATE FUNCTION fn_order_total_with_tax(
    p_order_id INT
)
RETURNS DECIMAL(15,2)
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(15,2);

    SELECT COALESCE(SUM(quantity * unit_price), 0)
    INTO v_total
    FROM order_lines
    WHERE order_id = p_order_id;

    RETURN ROUND(v_total * 1.18, 2);
END $$

DELIMITER ;

CALL sp_place_order('Akila', 1, 2, @order_number);

SELECT @order_number AS order_number;

SELECT * FROM orders;
SELECT * FROM order_lines;
SELECT * FROM products;

SELECT
    order_id,
    customer_name,
    fn_order_total_with_tax(order_id) AS total_with_tax
FROM orders;



SELECT * FROM products;
SELECT * FROM orders;

