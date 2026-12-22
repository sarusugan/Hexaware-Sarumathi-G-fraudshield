-- DAY 5 - SET 2 - SAMPLE DATA
USE BankAccountsDB;
GO

-- 1. CUSTOMER
INSERT INTO Customer (CustomerName, Address)
VALUES
('Arun', 'Chennai'),
('Priya', 'Coimbatore'),
('Rahul', 'Bangalore'),
('Meena', 'Salem'),
('Karthik', 'Madurai'),
('Divya', 'Erode'),
('Ravi', 'Trichy'),
('Anitha', 'Mumbai'),
('Vijay', 'Delhi'),
('Lakshmi', 'Hyderabad');
GO

-- 2. BRANCH
INSERT INTO Branch (BranchName)
VALUES
('Chennai Main'),
('Coimbatore Main'),
('Bangalore Main'),
('Salem Main'),
('Madurai Main'),
('Erode Main'),
('Trichy Main'),
('Mumbai Main'),
('Delhi Main'),
('Hyderabad Main');
GO

-- 3. RELATIONSHIP MANAGER
INSERT INTO RelationshipManager (ManagerName, BranchID)
VALUES
('Manager Arun', 1),
('Manager Priya', 2),
('Manager Rahul', 3),
('Manager Meena', 4),
('Manager Karthik', 5),
('Manager Divya', 6),
('Manager Ravi', 7),
('Manager Anitha', 8),
('Manager Vijay', 9),
('Manager Lakshmi', 10);
GO

-- 4. ACCOUNT TYPE
INSERT INTO AccountType (AccountTypeName)
VALUES
('Savings'),
('Current'),
('Salary');
GO

-- 5. ACCOUNT
INSERT INTO Account
(AccountNumber, CustomerID, AccountTypeID,
 BranchID, ManagerID, Balance, OpenedDate)
VALUES
('ACC1001', 1, 1, 1, 1, 25000, DATEADD(DAY,-20,GETDATE())),
('ACC1002', 2, 2, 2, 2, 50000, DATEADD(DAY,-40,GETDATE())),
('ACC1003', 3, 1, 3, 3, 15000, DATEADD(DAY,-60,GETDATE())),
('ACC1004', 4, 3, 4, 4, 30000, DATEADD(DAY,-70,GETDATE())),
('ACC1005', 5, 1, 5, 5, 45000, DATEADD(DAY,-80,GETDATE())),
('ACC1006', 6, 2, 6, 6, 60000, DATEADD(DAY,-90,GETDATE())),
('ACC1007', 7, 1, 7, 7, 12000, DATEADD(DAY,-100,GETDATE())),
('ACC1008', 8, 3, 8, 8, 35000, DATEADD(DAY,-110,GETDATE())),
('ACC1009', 9, 1, 9, 9, 55000, DATEADD(DAY,-120,GETDATE())),
('ACC1010', 10, 2, 10, 10, 70000, DATEADD(DAY,-130,GETDATE()));
GO

-- 6. BANK TRANSACTIONS
INSERT INTO BankTransaction
(AccountID, TransactionDetails, TransactionDate,
 TransactionType, Amount)
VALUES
(1, 'Cash Deposit', DATEADD(DAY,-2,GETDATE()), 'Deposit', 5000),
(2, 'ATM Withdrawal', DATEADD(DAY,-3,GETDATE()), 'Withdrawal', 2000),
(3, 'Online Transfer', DATEADD(DAY,-4,GETDATE()), 'Transfer', 3000),
(4, 'Salary Credit', DATEADD(DAY,-5,GETDATE()), 'Deposit', 10000),
(5, 'Cash Deposit', DATEADD(DAY,-6,GETDATE()), 'Deposit', 4000),
(6, 'Bill Payment', DATEADD(DAY,-7,GETDATE()), 'Withdrawal', 1500),
(7, 'Online Transfer', DATEADD(DAY,-8,GETDATE()), 'Transfer', 2500),
(8, 'Cash Withdrawal', DATEADD(DAY,-9,GETDATE()), 'Withdrawal', 3000),
(9, 'Salary Credit', DATEADD(DAY,-10,GETDATE()), 'Deposit', 8000),
(10, 'Cash Deposit', DATEADD(DAY,-11,GETDATE()), 'Deposit', 6000);
GO

-- VERIFY DATA
SELECT * FROM Customer;
SELECT * FROM Branch;
SELECT * FROM RelationshipManager;
SELECT * FROM AccountType;
SELECT * FROM Account;
SELECT * FROM BankTransaction;
GO