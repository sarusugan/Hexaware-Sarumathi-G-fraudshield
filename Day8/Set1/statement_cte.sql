/*
Day 8 Set 1 - Task 4
Monthly statement using a CTE, ROW_NUMBER and LAG.
Run 00_setup.sql and transfer.sql first.
Change @AccountID and @StatementMonth as required.
*/
USE BankFundsTransferLab;
GO
DECLARE @AccountID INT = 1001;
DECLARE @StatementMonth DATE = '2026-12-01';
DECLARE @MonthStart DATE = DATEFROMPARTS(YEAR(@StatementMonth), MONTH(@StatementMonth), 1);
DECLARE @MonthEnd DATE = DATEADD(MONTH, 1, @MonthStart);
DECLARE @OpeningBalance DECIMAL(18,2);

SELECT @OpeningBalance = CurrentBalance
FROM dbo.BankAccount
WHERE AccountID = @AccountID;

IF @OpeningBalance IS NULL
    THROW 51100, 'Account does not exist.', 1;

/*
For a real historical statement, opening balance should be stored as an opening
balance or reconstructed from a dated opening snapshot. This training schema
starts from the seeded account balance and records transactions performed in
the exercise. Therefore the report derives the opening balance as current
balance minus all ledger effects, then adds transactions chronologically.
*/
DECLARE @DerivedOpeningBalance DECIMAL(18,2);
DECLARE @MonthOpeningBalance DECIMAL(18,2);

-- Reconstruct the original seeded balance from the current balance and all
-- ledger movements, then roll it forward through entries before this month.
SELECT @DerivedOpeningBalance =
    @OpeningBalance -
    COALESCE(SUM(CASE
        WHEN TransactionType = 'TRANSFER_CREDIT' THEN Amount
        WHEN TransactionType IN ('TRANSFER_DEBIT','FEE') THEN -Amount
        ELSE 0 END), 0)
FROM dbo.BankTransaction
WHERE AccountID = @AccountID;

SELECT @MonthOpeningBalance =
    @DerivedOpeningBalance +
    COALESCE(SUM(CASE
        WHEN TransactionType = 'TRANSFER_CREDIT' THEN Amount
        WHEN TransactionType IN ('TRANSFER_DEBIT','FEE') THEN -Amount
        ELSE 0 END), 0)
FROM dbo.BankTransaction
WHERE AccountID = @AccountID
  AND TransactionDate < @MonthStart;

;WITH MonthlyTransactions AS
(
    SELECT
        bt.TransactionID,
        bt.AccountID,
        bt.TransferRef,
        bt.TransactionDate,
        bt.TransactionType,
        bt.Description,
        CASE
            WHEN bt.TransactionType = 'TRANSFER_CREDIT' THEN bt.Amount
            WHEN bt.TransactionType IN ('TRANSFER_DEBIT','FEE') THEN -bt.Amount
            ELSE 0
        END AS SignedAmount
    FROM dbo.BankTransaction AS bt
    WHERE bt.AccountID = @AccountID
      AND bt.TransactionDate >= @MonthStart
      AND bt.TransactionDate < @MonthEnd
),
RunningStatement AS
(
    SELECT
        TransactionID,
        AccountID,
        TransferRef,
        TransactionDate,
        TransactionType,
        Description,
        SignedAmount,
        @DerivedOpeningBalance
          + SUM(SignedAmount) OVER
            (PARTITION BY AccountID
             ORDER BY TransactionDate, TransactionID
             ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS BalanceAfterTransaction,
        ROW_NUMBER() OVER
            (PARTITION BY AccountID
             ORDER BY TransactionDate, TransactionID) AS TransactionNumber
    FROM MonthlyTransactions
),
StatementWithPreviousBalance AS
(
    SELECT
        *,
        LAG(BalanceAfterTransaction, 1, @MonthOpeningBalance) OVER
          (PARTITION BY AccountID
           ORDER BY TransactionDate, TransactionID) AS PreviousBalance
    FROM RunningStatement
)
SELECT
    AccountID,
    TransactionNumber,
    TransactionID,
    TransactionDate,
    TransactionType,
    Description,
    SignedAmount,
    PreviousBalance,
    BalanceAfterTransaction
FROM StatementWithPreviousBalance
ORDER BY TransactionDate, TransactionID;
GO
