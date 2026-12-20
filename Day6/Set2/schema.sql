
-- DAY 6 - SET 2 - INSURANCE POLICY REPORTING

CREATE DATABASE IF NOT EXISTS InsuranceDB;
USE InsuranceDB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    DateOfBirth DATE NOT NULL,
    City VARCHAR(50)
);

CREATE TABLE Agents (
    AgentID INT PRIMARY KEY,
    AgentName VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL
);

CREATE TABLE Policies (
    PolicyID INT PRIMARY KEY,
    PolicyNumber VARCHAR(30) NOT NULL UNIQUE,
    CustomerID INT NOT NULL,
    ProductID INT NOT NULL,
    AgentID INT NOT NULL,
    StartDate DATE NOT NULL,
    ExpiryDate DATE NOT NULL,
    Premium DECIMAL(10,2) NOT NULL,
    PolicyStatus VARCHAR(20) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID),
    FOREIGN KEY (AgentID) REFERENCES Agents(AgentID),
    CHECK (Premium >= 0)
);

CREATE TABLE Claims (
    ClaimID INT PRIMARY KEY,
    PolicyID INT NOT NULL,
    ClaimDate DATE NOT NULL,
    SettlementDate DATE,
    ClaimAmount DECIMAL(10,2) NOT NULL,
    ClaimStatus VARCHAR(30) NOT NULL,
    DamageCategory VARCHAR(50),
    FOREIGN KEY (PolicyID) REFERENCES Policies(PolicyID),
    CHECK (ClaimAmount >= 0)
);

SHOW TABLES;
