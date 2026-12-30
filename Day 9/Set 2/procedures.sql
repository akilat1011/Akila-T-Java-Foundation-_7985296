USE insurance_processing;

DROP FUNCTION IF EXISTS fn_premium_with_no_claim_discount;
DROP PROCEDURE IF EXISTS sp_renew_policy;

DELIMITER $$

CREATE FUNCTION fn_premium_with_no_claim_discount(
    p_policy_id INT
)
RETURNS DECIMAL(12,2)
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_premium DECIMAL(12,2);
    DECLARE v_claim_count INT;

    SELECT MAX(premium)
    INTO v_premium
    FROM policies
    WHERE policy_id = p_policy_id;

    SELECT COUNT(*)
    INTO v_claim_count
    FROM claims
    WHERE policy_id = p_policy_id;

    IF v_claim_count = 0 THEN
        RETURN ROUND(v_premium * 0.90, 2);
    ELSE
        RETURN v_premium;
    END IF;
END $$

CREATE PROCEDURE sp_renew_policy(
    IN p_policy_id INT
)
BEGIN
    DECLARE v_status VARCHAR(20) DEFAULT NULL;
    DECLARE v_old_premium DECIMAL(12,2);
    DECLARE v_new_premium DECIMAL(12,2);
    DECLARE v_pending_claims INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_status = NULL;

    START TRANSACTION;

    SELECT status, premium
    INTO v_status, v_old_premium
    FROM policies
    WHERE policy_id = p_policy_id
    FOR UPDATE;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Policy not found';
    END IF;

    IF v_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Policy is not active';
    END IF;

    SELECT COUNT(*)
    INTO v_pending_claims
    FROM claims
    WHERE policy_id = p_policy_id
    AND claim_status = 'PENDING';

    IF v_pending_claims > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Policy has pending claims';
    END IF;

    SET v_new_premium =
        fn_premium_with_no_claim_discount(p_policy_id);

    UPDATE policies
    SET premium = v_new_premium,
        due_date = DATE_ADD(
            GREATEST(due_date, CURDATE()),
            INTERVAL 1 MONTH
        )
    WHERE policy_id = p_policy_id;

    INSERT INTO policy_audit
    (policy_id, action_type, old_premium, new_premium)
    VALUES
    (p_policy_id, 'RENEWED', v_old_premium, v_new_premium);

    COMMIT;
END $$

DELIMITER ;

CALL sp_renew_policy(1);

SELECT * FROM policies;

SELECT * FROM policy_audit;

SELECT
    policy_id,
    policy_type,
    premium AS current_premium,
    fn_premium_with_no_claim_discount(policy_id)
    AS discounted_premium
FROM policies;
