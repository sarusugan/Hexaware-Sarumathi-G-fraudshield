
USE BankAccountsDB;

-- 1. VIEW ACCOUNTS BEFORE UPDATE
SELECT * FROM Account;

-- 2. UPDATE ACCOUNT BALANCE
UPDATE Account
SET Balance = 28000
WHERE AccountNumber = 'ACC1001';

-- 3. VIEW UPDATED ACCOUNT
SELECT * FROM Account
WHERE AccountNumber = 'ACC1001';

-- 4. DELETE A TEST ACCOUNT
-- Account 10 is selected for deletion
DELETE FROM Account
WHERE AccountNumber = 'ACC1010';

-- 5. VIEW ACCOUNTS AFTER DELETE
SELECT * FROM Account;

-- 6. AND CONDITION
SELECT * FROM Account
WHERE AccountType = 'Savings'
AND Balance > 20000;

-- 7. OR CONDITION
SELECT * FROM Account
WHERE AccountType = 'Savings'
OR AccountType = 'Current';

-- 8. IN CONDITION
SELECT * FROM Account
WHERE BranchID IN (1, 2, 3, 4);

-- 9. BETWEEN CONDITION
-- Accounts opened during last quarter (July to September 2026)
-- with balance above Rs. 20,000
SELECT * FROM Account
WHERE OpenDate BETWEEN '2026-07-01' AND '2026-09-30'
AND Balance > 20000;
