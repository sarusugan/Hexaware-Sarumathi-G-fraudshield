-- DAY 7 - SET 2: BANK LOAN PORTFOLIO
-- SQL Server 2025 / T-SQL
-- Run first. This script drops and recreates BankLoanDB.

USE master;
GO
IF DB_ID(N'BankLoanDB') IS NOT NULL
BEGIN
    ALTER DATABASE BankLoanDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BankLoanDB;
END;
GO
CREATE DATABASE BankLoanDB;
GO
USE BankLoanDB;
GO

CREATE TABLE dbo.Branches (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    City VARCHAR(60) NOT NULL,
    Region VARCHAR(40) NOT NULL
);

CREATE TABLE dbo.Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    City VARCHAR(60) NOT NULL
);

CREATE TABLE dbo.Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100) NOT NULL,
    BranchID INT NOT NULL,
    CONSTRAINT FK_Employees_Branches FOREIGN KEY (BranchID) REFERENCES dbo.Branches(BranchID)
);

CREATE TABLE dbo.Loans (
    LoanID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    BranchID INT NOT NULL,
    LoanOfficerID INT NOT NULL,
    LoanAmount DECIMAL(12,2) NOT NULL CHECK (LoanAmount > 0),
    InterestRate DECIMAL(5,2) NOT NULL CHECK (InterestRate >= 0),
    LoanDate DATE NOT NULL,
    TenureMonths INT NOT NULL CHECK (TenureMonths > 0),
    MonthlyInstallment DECIMAL(10,2) NOT NULL CHECK (MonthlyInstallment > 0),
    LoanStatus VARCHAR(20) NOT NULL,
    CONSTRAINT FK_Loans_Customers FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID),
    CONSTRAINT FK_Loans_Branches FOREIGN KEY (BranchID) REFERENCES dbo.Branches(BranchID),
    CONSTRAINT FK_Loans_Employees FOREIGN KEY (LoanOfficerID) REFERENCES dbo.Employees(EmployeeID),
    CONSTRAINT CK_Loans_Status CHECK (LoanStatus IN ('Active','Closed','Defaulted'))
);

CREATE TABLE dbo.Repayments (
    RepaymentID INT PRIMARY KEY,
    LoanID INT NOT NULL,
    RepaymentDate DATE NOT NULL,
    AmountPaid DECIMAL(10,2) NOT NULL CHECK (AmountPaid > 0),
    PaymentMethod VARCHAR(30) NOT NULL,
    CONSTRAINT FK_Repayments_Loans FOREIGN KEY (LoanID) REFERENCES dbo.Loans(LoanID)
);

CREATE TABLE dbo.Guarantors (
    GuarantorID INT PRIMARY KEY,
    LoanID INT NOT NULL,
    CustomerID INT NOT NULL,
    GuaranteeAmount DECIMAL(12,2) NOT NULL CHECK (GuaranteeAmount > 0),
    CONSTRAINT FK_Guarantors_Loans FOREIGN KEY (LoanID) REFERENCES dbo.Loans(LoanID),
    CONSTRAINT FK_Guarantors_Customers FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID)
);
GO
