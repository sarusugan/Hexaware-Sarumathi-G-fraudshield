
USE BankAccountsDB;

-- INSERT 10 BRANCHES
INSERT INTO Branch VALUES
(1,'Anna Nagar','Chennai'),
(2,'T Nagar','Chennai'),
(3,'Adyar','Chennai'),
(4,'MG Road','Bangalore'),
(5,'Indiranagar','Bangalore'),
(6,'Andheri','Mumbai'),
(7,'Bandra','Mumbai'),
(8,'Connaught Place','Delhi'),
(9,'Banjara Hills','Hyderabad'),
(10,'Kakkanad','Kochi');

-- INSERT 10 CUSTOMERS
INSERT INTO Customer VALUES
(1,'Arun','9000000001','arun@mail.com'),
(2,'Priya','9000000002','priya@mail.com'),
(3,'Kumar','9000000003','kumar@mail.com'),
(4,'Divya','9000000004','divya@mail.com'),
(5,'Ravi','9000000005','ravi@mail.com'),
(6,'Meena','9000000006','meena@mail.com'),
(7,'Siva','9000000007','siva@mail.com'),
(8,'Anu','9000000008','anu@mail.com'),
(9,'Manoj','9000000009','manoj@mail.com'),
(10,'Lakshmi','9000000010','lakshmi@mail.com');

-- INSERT 10 ACCOUNTS
INSERT INTO Account
(AccountNumber, AccountType, Balance, OpenDate, BranchID)
VALUES
('ACC1001','Savings',25000,'2026-07-10',1),
('ACC1002','Current',50000,'2026-07-15',2),
('ACC1003','Savings',15000,'2026-08-05',3),
('ACC1004','Savings',40000,'2026-08-20',4),
('ACC1005','Current',75000,'2026-09-01',5),
('ACC1006','Savings',30000,'2026-09-12',6),
('ACC1007','Current',90000,'2026-10-05',7),
('ACC1008','Savings',12000,'2026-10-15',8),
('ACC1009','Savings',60000,'2026-11-01',9),
('ACC1010','Current',45000,'2026-11-10',10);

-- INSERT ACCOUNT HOLDERS
INSERT INTO AccountHolder VALUES
(1,1,'Primary'),
(2,2,'Primary'),
(3,3,'Primary'),
(4,4,'Primary'),
(5,5,'Primary'),
(6,6,'Primary'),
(7,7,'Primary'),
(8,8,'Primary'),
(9,9,'Primary'),
(10,10,'Primary');

-- VERIFY RECORDS
SELECT * FROM Branch;
SELECT * FROM Customer;
SELECT * FROM Account;
SELECT * FROM AccountHolder;
