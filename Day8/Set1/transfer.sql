USE BankTransferDB;

DELIMITER //

-- PROCEDURE 1: Successful funds transfer
CREATE PROCEDURE MakeTransfer(
    IN p_from INT,
    IN p_to INT,
    IN p_amount DECIMAL(12,2)
)
BEGIN
    DECLARE v_balance DECIMAL(12,2);
    DECLARE v_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT balance, account_status
    INTO v_balance, v_status
    FROM Accounts
    WHERE account_id = p_from
    FOR UPDATE;

    IF v_status <> 'Active' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Source account is inactive';
    END IF;

    IF p_amount <= 0 OR v_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid amount or insufficient balance';
    END IF;

    SELECT account_status
    INTO v_status
    FROM Accounts
    WHERE account_id = p_to
    FOR UPDATE;

    IF v_status <> 'Active' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Destination account is inactive';
    END IF;

    UPDATE Accounts
    SET balance = balance - p_amount
    WHERE account_id = p_from;

    UPDATE Accounts
    SET balance = balance + p_amount
    WHERE account_id = p_to;

    INSERT INTO Transactions
    (from_account, to_account, transaction_type,
     amount, transaction_date, balance_after, description)
    VALUES
    (p_from, p_to, 'Transfer', p_amount,
     NOW(), v_balance - p_amount, 'Successful transfer');

    COMMIT;
END//


-- PROCEDURE 2: Deliberate failure after debit
CREATE PROCEDURE TestRollback(
    IN p_from INT,
    IN p_to INT,
    IN p_amount DECIMAL(12,2)
)
BEGIN
    DECLARE v_balance DECIMAL(12,2);
    DECLARE v_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT balance, account_status
    INTO v_balance, v_status
    FROM Accounts
    WHERE account_id = p_from
    FOR UPDATE;

    IF v_status <> 'Active' OR v_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Transfer validation failed';
    END IF;

    UPDATE Accounts
    SET balance = balance - p_amount
    WHERE account_id = p_from;

    -- Deliberate error after debit
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Testing rollback after debit';

    UPDATE Accounts
    SET balance = balance + p_amount
    WHERE account_id = p_to;

    COMMIT;
END//


-- PROCEDURE 3: SAVEPOINT fee rollback
CREATE PROCEDURE TransferWithSavepoint(
    IN p_from INT,
    IN p_to INT,
    IN p_amount DECIMAL(12,2)
)
BEGIN
    DECLARE v_balance DECIMAL(12,2);
    DECLARE v_status VARCHAR(20);
    DECLARE v_transaction_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT balance, account_status
    INTO v_balance, v_status
    FROM Accounts
    WHERE account_id = p_from
    FOR UPDATE;

    IF v_status <> 'Active' OR v_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid source account or insufficient balance';
    END IF;

    SELECT account_status
    INTO v_status
    FROM Accounts
    WHERE account_id = p_to
    FOR UPDATE;

    IF v_status <> 'Active' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Destination account is inactive';
    END IF;

    UPDATE Accounts
    SET balance = balance - p_amount
    WHERE account_id = p_from;

    UPDATE Accounts
    SET balance = balance + p_amount
    WHERE account_id = p_to;

    INSERT INTO Transactions
    (from_account, to_account, transaction_type,
     amount, transaction_date, balance_after, description)
    VALUES
    (p_from, p_to, 'Transfer', p_amount,
     NOW(), v_balance - p_amount, 'Transfer with fee savepoint');

    SET v_transaction_id = LAST_INSERT_ID();

    SAVEPOINT before_fee;

    INSERT INTO TransferFees
    (transaction_id, fee_amount, fee_date)
    VALUES
    (v_transaction_id, 50.00, NOW());

    -- Roll back only the fee insertion
    ROLLBACK TO SAVEPOINT before_fee;

    RELEASE SAVEPOINT before_fee;

    -- Transfer remains successful
    COMMIT;
END//

DELIMITER ;


-- Check balances before the deliberate failure
SELECT * FROM Accounts;

-- Run deliberate rollback test
CALL TestRollback(101, 102, 5000);

-- Check balances again: they should remain unchanged
SELECT * FROM Accounts;

-- Run successful transfer
CALL MakeTransfer(101, 102, 2000);

-- Run transfer with fee savepoint
CALL TransferWithSavepoint(102, 103, 1000);

-- Verify final account balances
SELECT * FROM Accounts;

-- Verify transactions
SELECT * FROM Transactions;

-- Fee should not be posted for the savepoint example
SELECT * FROM TransferFees;