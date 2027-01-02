USE BankDB;
WITH MonthlyStatement AS
(
    SELECT
        account_id,
        transaction_id,
        transaction_type,
        amount,
        balance_after,
        transaction_date,

        ROW_NUMBER() OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
        ) AS transaction_number,

        LAG(balance_after) OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
        ) AS previous_balance

    FROM Transactions

    WHERE transaction_date >=
    CURRENT_DATE - INTERVAL 1 MONTH
)

SELECT
    account_id,
    transaction_id,
    transaction_type,
    amount,
    transaction_date,
    previous_balance,
    balance_after,
    transaction_number

FROM MonthlyStatement

ORDER BY account_id, transaction_date, transaction_id;


-- Display all transactions (for demonstration)

WITH MonthlyStatement AS
(
    SELECT
        account_id,
        transaction_id,
        transaction_type,
        amount,
        balance_after,

        ROW_NUMBER() OVER (
            PARTITION BY account_id
            ORDER BY transaction_id
        ) AS row_num,

        LAG(balance_after) OVER (
            PARTITION BY account_id
            ORDER BY transaction_id
        ) AS previous_balance

    FROM Transactions
)

SELECT *
FROM MonthlyStatement;
