USE retail_audit;

SELECT * FROM product_price;

UPDATE product_price
SET price = 48000
WHERE product_id = 1;

SELECT * FROM price_audit;

UPDATE product_price
SET price = price + 500
WHERE product_id IN (2, 3, 4);

SELECT * FROM product_price;

SELECT * FROM price_audit;

SELECT
    TRIGGER_NAME,
    EVENT_MANIPULATION,
    EVENT_OBJECT_TABLE,
    ACTION_TIMING
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'retail_audit';

UPDATE product_price
SET price = 20000
WHERE product_id = 1;
