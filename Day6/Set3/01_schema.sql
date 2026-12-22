-- DAY 6 - SET 3: TELECOM USAGE AND BILLING
-- SQL Server 2025 / T-SQL
-- Run this file first. It recreates TelecomDB, so existing objects in that
-- database will be deleted. Change the database name if you need to preserve it.

USE master;
GO
IF DB_ID(N'TelecomDB') IS NOT NULL
BEGIN
    ALTER DATABASE TelecomDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE TelecomDB;
END;
GO
CREATE DATABASE TelecomDB;
GO
USE TelecomDB;
GO

CREATE TABLE dbo.plans (
    plan_id INT NOT NULL PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL,
    data_limit_gb DECIMAL(8,2) NOT NULL,
    monthly_fee DECIMAL(10,2) NOT NULL
);

CREATE TABLE dbo.subscribers (
    subscriber_id INT NOT NULL PRIMARY KEY,
    subscriber_name VARCHAR(80) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    circle_name VARCHAR(40) NOT NULL,
    plan_id INT NOT NULL,
    CONSTRAINT FK_subscribers_plans
        FOREIGN KEY (plan_id) REFERENCES dbo.plans(plan_id)
);

CREATE TABLE dbo.call_records (
    call_id INT NOT NULL PRIMARY KEY,
    subscriber_id INT NOT NULL,
    call_date DATETIME2(0) NOT NULL,
    duration_minutes DECIMAL(8,2) NOT NULL,
    data_used_gb DECIMAL(8,3) NULL,
    CONSTRAINT FK_call_records_subscribers
        FOREIGN KEY (subscriber_id) REFERENCES dbo.subscribers(subscriber_id)
);

CREATE TABLE dbo.invoices (
    invoice_id INT NOT NULL PRIMARY KEY,
    subscriber_id INT NOT NULL,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    invoice_amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    CONSTRAINT FK_invoices_subscribers
        FOREIGN KEY (subscriber_id) REFERENCES dbo.subscribers(subscriber_id),
    CONSTRAINT CK_invoices_payment_status
        CHECK (payment_status IN ('Paid','Unpaid','Overdue'))
);
GO
