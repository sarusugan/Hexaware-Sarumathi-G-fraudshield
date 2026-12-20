
-- DAY 5 SET 2 - TASK 2
-- BANK BRANCH ACCOUNTS

CREATE DATABASE IF NOT EXISTS BankAccountsDB;
USE BankAccountsDB;

CREATE TABLE Branch (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    BranchCity VARCHAR(100) NOT NULL
);

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(15) UNIQUE,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Account (
    AccountID INT PRIMARY KEY AUTO_INCREMENT,
    AccountNumber VARCHAR(20) NOT NULL UNIQUE,
    AccountType VARCHAR(20) NOT NULL,
    Balance DECIMAL(12,2) NOT NULL DEFAULT 0,
    OpenDate DATE NOT NULL,
    BranchID INT NOT NULL,

    CONSTRAINT chk_account_type
        CHECK (AccountType IN ('Savings', 'Current')),

    CONSTRAINT chk_balance
        CHECK (Balance >= 0),

    FOREIGN KEY (BranchID)
        REFERENCES Branch(BranchID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE AccountHolder (
    AccountID INT NOT NULL,
    CustomerID INT NOT NULL,
    HolderRole VARCHAR(30) DEFAULT 'Primary',

    PRIMARY KEY (AccountID, CustomerID),

    FOREIGN KEY (AccountID)
        REFERENCES Account(AccountID)
        ON DELETE CASCADE,

    FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID)
        ON DELETE RESTRICT
);

SHOW TABLES;
