/*
Day 8 Set 1 - Task 1, 2 and 3
SQL Server 2025 / T-SQL
Run 00_setup.sql first, then run this entire file.
Demonstrates:
  1) validated transfer with TRY/CATCH, THROW, BEGIN TRAN, COMMIT, ROLLBACK
  2) deliberate error after debit and proof that balances are unchanged
  3) SAVE TRANSACTION to undo only the fee step while retaining the transfer
*/
USE BankFundsTransferLab;
GO
SET NOCOUNT ON;
SET XACT_ABORT OFF;
GO

/* TASK 1: Successful funds transfer */
DECLARE
    @FromAccount INT = 1001,
    @ToAccount   INT = 1002,
    @Amount      DECIMAL(18,2) = 250.00,
    @TransferRef UNIQUEIDENTIFIER = NEWID(),
    @FromStatus  VARCHAR(10),
    @ToStatus    VARCHAR(10),
    @FromBalance DECIMAL(18,2);

BEGIN TRY
    BEGIN TRANSACTION;

    -- Lock both rows while validating and updating to prevent competing transfers
    -- from spending the same balance.
    SELECT @FromStatus = AccountStatus, @FromBalance = CurrentBalance
    FROM dbo.BankAccount WITH (UPDLOCK, HOLDLOCK)
    WHERE AccountID = @FromAccount;

    SELECT @ToStatus = AccountStatus
    FROM dbo.BankAccount WITH (UPDLOCK, HOLDLOCK)
    WHERE AccountID = @ToAccount;

    IF @FromStatus IS NULL OR @ToStatus IS NULL
        THROW 51001, 'Source or destination account does not exist.', 1;

    IF @FromStatus <> 'ACTIVE' OR @ToStatus <> 'ACTIVE'
        THROW 51002, 'Both accounts must be ACTIVE.', 1;

    IF @Amount <= 0
        THROW 51003, 'Transfer amount must be greater than zero.', 1;

    IF @FromBalance < @Amount
        THROW 51004, 'Insufficient funds in source account.', 1;

    UPDATE dbo.BankAccount
      SET CurrentBalance = CurrentBalance - @Amount
      WHERE AccountID = @FromAccount;

    UPDATE dbo.BankAccount
      SET CurrentBalance = CurrentBalance + @Amount
      WHERE AccountID = @ToAccount;

    INSERT dbo.BankTransaction(TransferRef, AccountID, TransactionType, Amount, Description)
    VALUES
      (@TransferRef, @FromAccount, 'TRANSFER_DEBIT', @Amount, N'Transfer to account ' + CONVERT(NVARCHAR(20), @ToAccount)),
      (@TransferRef, @ToAccount, 'TRANSFER_CREDIT', @Amount, N'Transfer from account ' + CONVERT(NVARCHAR(20), @FromAccount));

    COMMIT TRANSACTION;
    PRINT 'TASK 1: Transfer committed successfully.';
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    PRINT CONCAT('TASK 1 ERROR: ', ERROR_MESSAGE());
    THROW;
END CATCH;
GO

-- Evidence for Task 1: the two entries share one transfer reference.
SELECT TransactionID, TransferRef, AccountID, TransactionType, Amount, TransactionDate, Description
FROM dbo.BankTransaction
ORDER BY TransactionID DESC;
SELECT AccountID, AccountHolder, AccountStatus, CurrentBalance
FROM dbo.BankAccount
WHERE AccountID IN (1001,1002)
ORDER BY AccountID;
GO

/* TASK 2: Deliberate failure AFTER debit.
   The debit is executed, then THROW simulates a downstream failure.
   CATCH rolls back the whole transaction. Before/after balances are displayed.
*/
DECLARE
    @FailFrom INT = 1001,
    @FailTo INT = 1002,
    @FailAmount DECIMAL(18,2) = 125.00,
    @BeforeFrom DECIMAL(18,2),
    @BeforeTo DECIMAL(18,2),
    @AfterFrom DECIMAL(18,2),
    @AfterTo DECIMAL(18,2);

SELECT @BeforeFrom = CurrentBalance FROM dbo.BankAccount WHERE AccountID = @FailFrom;
SELECT @BeforeTo = CurrentBalance FROM dbo.BankAccount WHERE AccountID = @FailTo;

BEGIN TRY
    BEGIN TRANSACTION;

    IF NOT EXISTS
       (SELECT 1 FROM dbo.BankAccount WITH (UPDLOCK, HOLDLOCK)
        WHERE AccountID = @FailFrom AND AccountStatus = 'ACTIVE'
          AND CurrentBalance >= @FailAmount)
        THROW 51010, 'Source account is missing, inactive or has insufficient funds.', 1;

    IF NOT EXISTS
       (SELECT 1 FROM dbo.BankAccount WITH (UPDLOCK, HOLDLOCK)
        WHERE AccountID = @FailTo AND AccountStatus = 'ACTIVE')
        THROW 51011, 'Destination account is missing or inactive.', 1;

    UPDATE dbo.BankAccount
       SET CurrentBalance = CurrentBalance - @FailAmount
       WHERE AccountID = @FailFrom;

    -- Deliberate failure after the debit, before crediting the destination.
    THROW 51012, 'DELIBERATE TEST FAILURE: simulate a failure after debit.', 1;

    -- This statement is intentionally unreachable.
    UPDATE dbo.BankAccount
       SET CurrentBalance = CurrentBalance + @FailAmount
       WHERE AccountID = @FailTo;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    PRINT CONCAT('TASK 2 EXPECTED ERROR: ', ERROR_MESSAGE());
END CATCH;

SELECT @AfterFrom = CurrentBalance FROM dbo.BankAccount WHERE AccountID = @FailFrom;
SELECT @AfterTo = CurrentBalance FROM dbo.BankAccount WHERE AccountID = @FailTo;

SELECT
    @BeforeFrom AS SourceBalanceBefore,
    @AfterFrom AS SourceBalanceAfter,
    @BeforeTo AS DestinationBalanceBefore,
    @AfterTo AS DestinationBalanceAfter,
    CASE WHEN @BeforeFrom = @AfterFrom AND @BeforeTo = @AfterTo
         THEN 'PASS - rollback restored both balances'
         ELSE 'FAIL - balances changed'
    END AS RollbackEvidence;
GO

/* TASK 3: SAVEPOINT - retain the transfer, undo only the fee posting.
   Transfer is completed first. A savepoint is then created. The fee debit and
   fee ledger row are attempted, then a deliberate fee-stage error is caught.
   ROLLBACK TRANSACTION FeeSavepoint undoes only the fee stage.
*/
DECLARE
    @FeeFrom INT = 1001,
    @FeeTo INT = 1002,
    @FeeAmount DECIMAL(18,2) = 80.00,
    @Fee DECIMAL(18,2) = 5.00,
    @FeeTransferRef UNIQUEIDENTIFIER = NEWID(),
    @FeeStatusFrom VARCHAR(10),
    @FeeStatusTo VARCHAR(10),
    @FeeBalance DECIMAL(18,2);

BEGIN TRY
    BEGIN TRANSACTION;

    SELECT @FeeStatusFrom = AccountStatus, @FeeBalance = CurrentBalance
    FROM dbo.BankAccount WITH (UPDLOCK, HOLDLOCK)
    WHERE AccountID = @FeeFrom;

    SELECT @FeeStatusTo = AccountStatus
    FROM dbo.BankAccount WITH (UPDLOCK, HOLDLOCK)
    WHERE AccountID = @FeeTo;

    IF @FeeStatusFrom IS NULL OR @FeeStatusTo IS NULL
        THROW 51020, 'Source or destination account does not exist.', 1;
    IF @FeeStatusFrom <> 'ACTIVE' OR @FeeStatusTo <> 'ACTIVE'
        THROW 51021, 'Both accounts must be ACTIVE.', 1;
    IF @FeeAmount <= 0 OR @FeeBalance < @FeeAmount
        THROW 51022, 'Invalid transfer amount or insufficient funds.', 1;

    -- Main transfer: this portion will be retained.
    UPDATE dbo.BankAccount SET CurrentBalance = CurrentBalance - @FeeAmount WHERE AccountID = @FeeFrom;
    UPDATE dbo.BankAccount SET CurrentBalance = CurrentBalance + @FeeAmount WHERE AccountID = @FeeTo;

    INSERT dbo.BankTransaction(TransferRef, AccountID, TransactionType, Amount, Description)
    VALUES
      (@FeeTransferRef, @FeeFrom, 'TRANSFER_DEBIT', @FeeAmount, N'Savepoint demo transfer debit'),
      (@FeeTransferRef, @FeeTo, 'TRANSFER_CREDIT', @FeeAmount, N'Savepoint demo transfer credit');

    -- Savepoint marks the end of the successful transfer.
    SAVE TRANSACTION FeeSavepoint;

    BEGIN TRY
        -- Fee posting is the optional step to be rolled back.
        UPDATE dbo.BankAccount
           SET CurrentBalance = CurrentBalance - @Fee
           WHERE AccountID = @FeeFrom AND CurrentBalance >= @Fee;

        IF @@ROWCOUNT <> 1
            THROW 51023, 'Fee could not be debited.', 1;

        INSERT dbo.BankTransaction(TransferRef, AccountID, TransactionType, Amount, Description)
        VALUES (@FeeTransferRef, @FeeFrom, 'FEE', @Fee, N'Optional transfer fee');

        -- Deliberate error to prove only fee posting is undone.
        THROW 51024, 'DELIBERATE FEE-STAGE FAILURE: undo fee only.', 1;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() = 1
        BEGIN
            ROLLBACK TRANSACTION FeeSavepoint;
            PRINT CONCAT('TASK 3: Fee step rolled back to savepoint. ', ERROR_MESSAGE());
        END
        ELSE
            THROW;
    END CATCH;

    COMMIT TRANSACTION;
    PRINT 'TASK 3: Main transfer committed; fee step was rolled back.';
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    PRINT CONCAT('TASK 3 OUTER ERROR: ', ERROR_MESSAGE());
    THROW;
END CATCH;
GO

-- Evidence: transfer rows exist; no FEE row exists for the savepoint demo reference
-- (the exact reference is identified by the description).
SELECT TransactionID, TransferRef, AccountID, TransactionType, Amount, Description
FROM dbo.BankTransaction
WHERE Description LIKE N'Savepoint demo%'
   OR Description = N'Optional transfer fee'
ORDER BY TransactionID;

SELECT AccountID, AccountHolder, CurrentBalance
FROM dbo.BankAccount
WHERE AccountID IN (1001,1002)
ORDER BY AccountID;
GO

-- Final account and ledger snapshot.
SELECT AccountID, AccountHolder, AccountStatus, CurrentBalance
FROM dbo.BankAccount ORDER BY AccountID;
SELECT TransactionType, COUNT(*) AS EntryCount, SUM(Amount) AS TotalAmount
FROM dbo.BankTransaction
GROUP BY TransactionType
ORDER BY TransactionType;
GO
