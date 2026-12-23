
USE FraudShieldDB;
GO

-- 1. Insert 10 Customers
INSERT INTO Customer (FirstName, LastName, Email)
VALUES
('Arun', 'Kumar', 'arun@gmail.com'),
('Priya', 'Sharma', 'priya@gmail.com'),
('Rahul', 'Raj', 'rahul@gmail.com'),
('Divya', 'Mohan', 'divya@gmail.com'),
('Karthik', 'Raja', 'karthik@gmail.com'),
('Anitha', 'Devi', 'anitha@gmail.com'),
('Vijay', 'Kumar', 'vijay@gmail.com'),
('Meena', 'Lakshmi', 'meena@gmail.com'),
('Suresh', 'Babu', 'suresh@gmail.com'),
('Nisha', 'Priya', 'nisha@gmail.com');
GO

-- 2. Insert 10 Cards
INSERT INTO Card (CustomerID, CardNumberMasked, Status)
VALUES
(1, 'XXXX-XXXX-XXXX-1001', 'Active'),
(2, 'XXXX-XXXX-XXXX-1002', 'Active'),
(3, 'XXXX-XXXX-XXXX-1003', 'Active'),
(4, 'XXXX-XXXX-XXXX-1004', 'Active'),
(5, 'XXXX-XXXX-XXXX-1005', 'Active'),
(6, 'XXXX-XXXX-XXXX-1006', 'Active'),
(7, 'XXXX-XXXX-XXXX-1007', 'Active'),
(8, 'XXXX-XXXX-XXXX-1008', 'Active'),
(9, 'XXXX-XXXX-XXXX-1009', 'Active'),
(10, 'XXXX-XXXX-XXXX-1010', 'Active');
GO

-- 3. Insert 10 Merchants
INSERT INTO Merchant (MerchantName, Category)
VALUES
('Amazon', 'Shopping'),
('Flipkart', 'Shopping'),
('BigBasket', 'Grocery'),
('Swiggy', 'Food'),
('Zomato', 'Food'),
('Myntra', 'Fashion'),
('Uber', 'Transport'),
('BookMyShow', 'Entertainment'),
('Reliance Digital', 'Electronics'),
('Apollo Pharmacy', 'Healthcare');
GO

-- Verify inserted records
SELECT * FROM Customer;
SELECT * FROM Card;
SELECT * FROM Merchant;
GO
