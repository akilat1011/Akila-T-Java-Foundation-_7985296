USE telecom_processing;

DROP PROCEDURE IF EXISTS sp_recharge;
DROP FUNCTION IF EXISTS fn_validity_days_left;

DELIMITER $$

CREATE PROCEDURE sp_recharge(
    IN p_subscriber_id INT,
    IN p_plan_id INT,
    IN p_amount DECIMAL(10,2),
    OUT p_new_balance DECIMAL(12,2)
)
BEGIN
    DECLARE v_balance DECIMAL(12,2);
    DECLARE v_subscriber_type VARCHAR(20);
    DECLARE v_plan_type VARCHAR(20);
    DECLARE v_plan_amount DECIMAL(10,2);
    DECLARE v_validity INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_new_balance = NULL;
        RESIGNAL;
    END;

    DECLARE EXIT HANDLER FOR NOT FOUND
    BEGIN
        ROLLBACK;
        SET p_new_balance = NULL;

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Subscriber or plan not found';
    END;

    SET p_new_balance = NULL;

    START TRANSACTION;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid recharge amount';
    END IF;

    SELECT balance, subscriber_type
    INTO v_balance, v_subscriber_type
    FROM subscribers
    WHERE subscriber_id = p_subscriber_id
    FOR UPDATE;

    IF v_subscriber_type <> 'PREPAID' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Only prepaid subscribers can recharge';
    END IF;

    SELECT plan_type, recharge_amount, validity_days
    INTO v_plan_type, v_plan_amount, v_validity
    FROM plans
    WHERE plan_id = p_plan_id
    FOR SHARE;

    IF v_plan_type <> 'PREPAID' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid prepaid plan';
    END IF;

    IF p_amount <> v_plan_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Amount does not match selected plan';
    END IF;

    SET p_new_balance = v_balance + p_amount;

    UPDATE subscribers
    SET balance = p_new_balance,
        plan_id = p_plan_id,
        validity_date = DATE_ADD(
            GREATEST(validity_date, CURDATE()),
            INTERVAL v_validity DAY
        )
    WHERE subscriber_id = p_subscriber_id;

    INSERT INTO recharge_history
    (subscriber_id, plan_id, amount)
    VALUES
    (p_subscriber_id, p_plan_id, p_amount);

    COMMIT;
END $$

CREATE FUNCTION fn_validity_days_left(
    p_subscriber_id INT
)
RETURNS INT
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_days INT;

    SELECT GREATEST(
        DATEDIFF(MAX(validity_date), CURDATE()), 0
    )
    INTO v_days
    FROM subscribers
    WHERE subscriber_id = p_subscriber_id;

    RETURN v_days;
END $$

DELIMITER ;

CALL sp_recharge(2, 2, 299, @new_balance);

SELECT @new_balance AS new_balance;

SELECT * FROM subscribers;

SELECT * FROM recharge_history;

SELECT
    subscriber_id,
    subscriber_name,
    validity_date,
    fn_validity_days_left(subscriber_id)
    AS validity_days_left
FROM subscribers;
