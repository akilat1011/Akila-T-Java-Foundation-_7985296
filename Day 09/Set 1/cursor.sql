USE retail_fulfilment;

DROP PROCEDURE IF EXISTS sp_pending_order_followup;

DELIMITER $$

CREATE PROCEDURE sp_pending_order_followup()
BEGIN
    DECLARE v_order_id INT;
    DECLARE done INT DEFAULT 0;

    DECLARE order_cursor CURSOR FOR
        SELECT o.order_id
        FROM orders o
        WHERE o.status = 'PENDING'
          AND o.order_date < NOW() - INTERVAL 3 DAY
          AND NOT EXISTS (
              SELECT 1
              FROM follow_ups f
              WHERE f.order_id = o.order_id
          );

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = 1;

    OPEN order_cursor;

    order_loop: LOOP

        FETCH order_cursor INTO v_order_id;

        IF done = 1 THEN
            LEAVE order_loop;
        END IF;

        INSERT INTO follow_ups
        (order_id, remarks)
        VALUES
        (v_order_id, 'Order pending for more than 3 days');

    END LOOP;

    CLOSE order_cursor;
END $$

DELIMITER ;

CALL sp_pending_order_followup();

SELECT * FROM follow_ups;

INSERT INTO follow_ups (order_id, remarks)
SELECT
    o.order_id,
    'Order pending for more than 3 days'
FROM orders o
WHERE o.status = 'PENDING'
  AND o.order_date < NOW() - INTERVAL 3 DAY
  AND NOT EXISTS (
      SELECT 1
      FROM follow_ups f
      WHERE f.order_id = o.order_id
  );

SELECT * FROM follow_ups;

