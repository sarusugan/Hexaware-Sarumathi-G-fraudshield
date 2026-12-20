USE BankTransferDB;

-- Monthly statement using CTE
WITH MonthlyStatement AS (
    SELECT
        transaction_id,
        from_account AS account_id,
        transaction_type,
        amount,
        transaction_date,
        balance_after,
        DATE_FORMAT(transaction_date, '%Y-%m') AS statement_month
    FROM Transactions

    UNION ALL

    SELECT
        transaction_id,
        to_account AS account_id,
        transaction_type,
        amount,
        transaction_date,
        NULL AS balance_after,
        DATE_FORMAT(transaction_date, '%Y-%m') AS statement_month
    FROM Transactions
),
StatementDetails AS (
    SELECT
        account_id,
        transaction_id,
        transaction_type,
        amount,
        transaction_date,
        balance_after,
        statement_month,

        ROW_NUMBER() OVER (
            PARTITION BY account_id, statement_month
            ORDER BY transaction_date, transaction_id
        ) AS row_number,

        LAG(balance_after) OVER (
            PARTITION BY account_id
            ORDER BY transaction_date, transaction_id
        ) AS previous_balance

    FROM MonthlyStatement
)
SELECT *
FROM StatementDetails
ORDER BY account_id, transaction_date;
WITH MonthlyTotals AS (
    SELECT
        DATE_FORMAT(transaction_date, '%Y-%m') AS month,
        COUNT(*) AS total_transactions,
        SUM(amount) AS total_transfer_amount
    FROM Transactions
    GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
)
SELECT *
FROM MonthlyTotals
ORDER BY month;