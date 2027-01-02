USE insurance_processing;

DROP PROCEDURE IF EXISTS sp_process_lapsed_policies;
DROP PROCEDURE IF EXISTS sp_process_lapsed_set_based;

DELIMITER $$

CREATE PROCEDURE sp_process_lapsed_policies(
    INOUT p_processed_count INT
)
BEGIN
    DECLARE v_policy_id INT;
    DECLARE v_premium DECIMAL(12,2);
    DECLARE done INT DEFAULT 0;

    DECLARE policy_cursor CURSOR FOR
        SELECT policy_id, premium
        FROM policies
        WHERE due_date < CURDATE()
        AND status = 'ACTIVE'
        FOR UPDATE;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SET p_processed_count = COALESCE(p_processed_count, 0);

    START TRANSACTION;

    OPEN policy_cursor;

    policy_loop: LOOP

        FETCH policy_cursor
        INTO v_policy_id, v_premium;

        IF done = 1 THEN
            LEAVE policy_loop;
        END IF;

        UPDATE policies
        SET status = 'LAPSED'
        WHERE policy_id = v_policy_id;

        INSERT INTO policy_audit
        (policy_id, action_type, old_premium, new_premium)
        VALUES
        (v_policy_id, 'LAPSED', v_premium, v_premium);

        SET p_processed_count = p_processed_count + 1;

    END LOOP;

    CLOSE policy_cursor;

    COMMIT;
END $$

CREATE PROCEDURE sp_process_lapsed_set_based(
    INOUT p_processed_count INT
)
BEGIN
    DECLARE v_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SET p_processed_count = COALESCE(p_processed_count, 0);

    START TRANSACTION;

    INSERT INTO policy_audit
    (policy_id, action_type, old_premium, new_premium)
    SELECT
        policy_id,
        'LAPSED',
        premium,
        premium
    FROM policies
    WHERE due_date < CURDATE()
    AND status = 'ACTIVE'
    FOR UPDATE;

    UPDATE policies
    SET status = 'LAPSED'
    WHERE due_date < CURDATE()
    AND status = 'ACTIVE';

    SET v_count = ROW_COUNT();

    SET p_processed_count = p_processed_count + v_count;

    COMMIT;
END $$

DELIMITER ;

SET @processed_count = 0;

CALL sp_process_lapsed_policies(@processed_count);

SELECT @processed_count AS cursor_processed_count;

SELECT * FROM policies;

SELECT * FROM policy_audit;

CALL sp_process_lapsed_set_based(@processed_count);

SELECT @processed_count AS total_processed_count;

SELECT * FROM policies;

SELECT * FROM policy_audit;
