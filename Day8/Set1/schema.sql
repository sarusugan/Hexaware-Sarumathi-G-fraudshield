CREATE DATABASE BankTransferDB;
USE BankTransferDB;

CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100),
    balance DECIMAL(12,2),
    account_status VARCHAR(20)
);

CREATE TABLE Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    from_account INT,
    to_account INT,
    transaction_type VARCHAR(30),
    amount DECIMAL(12,2),
    transaction_date DATETIME,
    balance_after DECIMAL(12,2),
    description VARCHAR(200),
    FOREIGN KEY (from_account) REFERENCES Accounts(account_id),
    FOREIGN KEY (to_account) REFERENCES Accounts(account_id)
);

CREATE TABLE TransferFees (
    fee_id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_id INT,
    fee_amount DECIMAL(10,2),
    fee_date DATETIME
);