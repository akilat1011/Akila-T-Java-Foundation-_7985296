USE telecom_processing;

DROP PROCEDURE IF EXISTS sp_low_balance_notification;

DELIMITER $$

CREATE PROCEDURE sp_low_balance_notification()
BEGIN
    DECLARE v_subscriber_id INT;
    DECLARE done INT DEFAULT 0;

    DECLARE subscriber_cursor CURSOR FOR
        SELECT subscriber_id
        FROM subscribers
        WHERE subscriber_type = 'PREPAID'
        AND balance < 50;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    OPEN subscriber_cursor;

    subscriber_loop: LOOP

        FETCH subscriber_cursor
        INTO v_subscriber_id;

        IF done = 1 THEN
            LEAVE subscriber_loop;
        END IF;

        INSERT INTO notifications
        (subscriber_id, message)
        VALUES
        (v_subscriber_id,
        'Low balance. Please recharge your account.');

    END LOOP;

    CLOSE subscriber_cursor;

    COMMIT;
END $$

DELIMITER ;

SET @cursor_start = NOW(6);

CALL sp_low_balance_notification();

SET @cursor_end = NOW(6);

SET @cursor_time = TIMESTAMPDIFF(
    MICROSECOND, @cursor_start, @cursor_end
);

SELECT * FROM notifications;

TRUNCATE TABLE notifications;

SET @set_start = NOW(6);

START TRANSACTION;

INSERT INTO notifications
(subscriber_id, message)
SELECT
    subscriber_id,
    'Low balance. Please recharge your account.'
FROM subscribers
WHERE subscriber_type = 'PREPAID'
AND balance < 50;

COMMIT;

SET @set_end = NOW(6);

SET @set_time = TIMESTAMPDIFF(
    MICROSECOND, @set_start, @set_end
);

SELECT * FROM notifications;

SELECT
    @cursor_time AS cursor_time_microseconds,
    @set_time AS set_based_time_microseconds,
    @cursor_time - @set_time AS time_difference;

SELECT
    'Cursor-Based' AS approach,
    @cursor_time / 1000 AS execution_time_ms

UNION ALL

SELECT
    'Set-Based',
    @set_time / 1000;
