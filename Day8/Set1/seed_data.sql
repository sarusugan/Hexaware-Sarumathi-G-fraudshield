USE BankTransferDB;

INSERT INTO Accounts VALUES
(101, 'Arun', 50000.00, 'Active'),
(102, 'Priya', 30000.00, 'Active'),
(103, 'Karthik', 20000.00, 'Active'),
(104, 'Meena', 15000.00, 'Inactive');

INSERT INTO Transactions
(from_account, to_account, transaction_type,
 amount, transaction_date, balance_after, description)
VALUES
(101, 102, 'Transfer', 5000, '2026-11-01 10:00:00', 45000, 'Monthly transfer'),
(102, 103, 'Transfer', 3000, '2026-11-05 11:00:00', 27000, 'Personal transfer'),
(101, 103, 'Transfer', 2000, '2026-12-01 09:30:00', 43000, 'December transfer'),
(103, 102, 'Transfer', 1500, '2026-12-10 14:00:00', 18500, 'Account transfer');