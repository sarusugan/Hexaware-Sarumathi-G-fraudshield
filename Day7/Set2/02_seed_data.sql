-- DAY 7 - SET 2: BANK LOAN PORTFOLIO SAMPLE DATA
USE BankLoanDB;
GO

INSERT INTO dbo.Branches (BranchID,BranchName,City,Region) VALUES
(1,'Chennai Main Branch','Chennai','South'),
(2,'Bengaluru City Branch','Bengaluru','South'),
(3,'Mumbai Central Branch','Mumbai','West'),
(4,'Delhi North Branch','Delhi','North'),
(5,'Coimbatore Branch','Coimbatore','South');

INSERT INTO dbo.Customers (CustomerID,CustomerName,Phone,City) VALUES
(101,'Arun Kumar','9000000101','Chennai'),
(102,'Priya Sharma','9000000102','Bengaluru'),
(103,'Karthik Raj','9000000103','Chennai'),
(104,'Meena Devi','9000000104','Mumbai'),
(105,'Ravi Kumar','9000000105','Delhi'),
(106,'Nila Prakash','9000000106','Coimbatore'),
(107,'Suresh Babu','9000000107','Bengaluru'),
(108,'Divya S','9000000108','Mumbai');

INSERT INTO dbo.Employees (EmployeeID,EmployeeName,BranchID) VALUES
(1,'Ramesh Iyer',1),(2,'Anita Rao',2),(3,'Vikram Shah',3),(4,'Farah Khan',4),(5,'Kavitha M',1);

INSERT INTO dbo.Loans
(LoanID,CustomerID,BranchID,LoanOfficerID,LoanAmount,InterestRate,LoanDate,TenureMonths,MonthlyInstallment,LoanStatus) VALUES
(2001,101,1,1,500000,9.50,'2025-01-15',60,10500,'Active'),
(2002,102,2,2,350000,10.00,'2025-03-10',48,8900,'Active'),
(2003,103,1,5,750000,8.75,'2024-11-20',72,13200,'Active'),
(2004,104,3,3,900000,9.25,'2025-02-05',84,14800,'Active'),
(2005,105,4,4,250000,11.00,'2025-05-12',36,8200,'Active'),
(2006,101,2,2,200000,10.50,'2025-07-01',36,6500,'Active'),
(2007,106,5,1,150000,12.00,'2025-08-18',24,7100,'Active'),
(2008,107,2,2,600000,9.00,'2024-09-05',60,12500,'Active'),
(2009,108,3,3,400000,10.25,'2025-09-25',48,10200,'Active'),
(2010,103,3,3,300000,10.75,'2025-10-10',36,9800,'Active'),
(2011,105,4,4,800000,8.50,'2024-06-15',84,12600,'Defaulted'),
(2012,102,1,5,180000,11.25,'2026-01-05',24,8400,'Active');

INSERT INTO dbo.Repayments (RepaymentID,LoanID,RepaymentDate,AmountPaid,PaymentMethod) VALUES
(1,2001,'2026-10-05',10500,'UPI'),(2,2001,'2026-11-05',10500,'UPI'),(3,2001,'2026-12-05',10500,'UPI'),
(4,2002,'2026-10-10',8900,'NEFT'),(5,2002,'2026-11-10',8900,'NEFT'),
(6,2003,'2026-09-20',13200,'UPI'),(7,2003,'2026-10-20',13200,'UPI'),(8,2003,'2026-11-20',13200,'UPI'),
(9,2004,'2026-08-05',14800,'NEFT'),(10,2004,'2026-09-05',14800,'NEFT'),(11,2004,'2026-10-05',14800,'NEFT'),
(12,2005,'2026-11-12',8200,'UPI'),
(13,2006,'2026-10-01',6500,'UPI'),(14,2006,'2026-11-01',6500,'UPI'),
(15,2007,'2026-09-18',7100,'Cash'),(16,2007,'2026-10-18',7100,'Cash'),
(17,2008,'2026-10-05',12500,'NEFT'),(18,2008,'2026-11-05',12500,'NEFT'),
(19,2009,'2026-09-25',10200,'UPI'),(20,2009,'2026-10-25',10200,'UPI'),
(21,2010,'2026-11-10',9800,'UPI'),
(22,2011,'2026-07-15',12600,'NEFT');

INSERT INTO dbo.Guarantors (GuarantorID,LoanID,CustomerID,GuaranteeAmount) VALUES
(1,2001,102,250000),(2,2002,101,175000),(3,2003,107,300000),
(4,2004,103,450000),(5,2005,108,125000),(6,2008,105,300000),
(7,2010,101,150000),(8,2011,104,400000);
GO

SELECT 'Branches' AS TableName,COUNT(*) AS RowsCount FROM dbo.Branches
UNION ALL SELECT 'Customers',COUNT(*) FROM dbo.Customers
UNION ALL SELECT 'Employees',COUNT(*) FROM dbo.Employees
UNION ALL SELECT 'Loans',COUNT(*) FROM dbo.Loans
UNION ALL SELECT 'Repayments',COUNT(*) FROM dbo.Repayments
UNION ALL SELECT 'Guarantors',COUNT(*) FROM dbo.Guarantors;
GO
