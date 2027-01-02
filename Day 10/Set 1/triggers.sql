CREATE DATABASE IF NOT EXISTS retail_audit;
USE retail_audit;

CREATE TABLE product_price (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    cost DECIMAL(10,2) NOT NULL,
    price DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE price_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_by VARCHAR(255),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO product_price VALUES
(1, 'Laptop', 35000, 45000),
(2, 'Mobile', 10000, 15000),
(3, 'Keyboard', 500, 800),
(4, 'Mouse', 300, 500),
(5, 'Monitor', 8000, 12000);

DELIMITER $$

CREATE TRIGGER before_price_update
BEFORE UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF NEW.price < NEW.cost THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Price cannot be below cost';
    END IF;
END$$

CREATE TRIGGER after_price_update
AFTER UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO price_audit
        (product_id, old_price, new_price,
         changed_by, changed_at)
        VALUES
        (OLD.product_id, OLD.price, NEW.price,
         USER(), CURRENT_TIMESTAMP);
    END IF;
END$$

DELIMITER ;
