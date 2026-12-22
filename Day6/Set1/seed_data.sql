-- DAY 6 - SET 1
-- RETAIL SALES SAMPLE DATA

USE RetailSalesDB;
GO

-- CUSTOMERS
INSERT INTO dbo.Customers
(CustomerID, CustomerName, City, Email)
VALUES
(1, 'Arun Kumar', 'Chennai', 'arun@mail.com'),
(2, 'Priya Sharma', 'Bangalore', 'priya@mail.com'),
(3, 'Karthik Raj', 'Chennai', 'karthik@mail.com'),
(4, 'Divya S', 'Mumbai', 'divya@mail.com'),
(5, 'Ravi Kumar', 'Delhi', 'ravi@mail.com'),
(6, 'Meena Devi', 'Bangalore', 'meena@mail.com'),
(7, 'Siva Raj', 'Chennai', 'siva@mail.com'),
(8, 'Anu Priya', 'Hyderabad', 'anu@mail.com'),
(9, 'Nisha Rao', 'Pune', 'nisha@mail.com');
GO

-- PRODUCTS
INSERT INTO dbo.Products
(ProductID, ProductName, Category, Price)
VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mouse', 'Electronics', 800),
(103, 'Keyboard', 'Electronics', 1500),
(104, 'Office Chair', 'Furniture', 7000),
(105, 'Desk', 'Furniture', 10000),
(106, 'Notebook', 'Stationery', 100);
GO

-- ORDERS
INSERT INTO dbo.Orders
(OrderID, CustomerID, OrderDate)
VALUES
(1001, 1, '2026-10-01'),
(1002, 2, '2026-10-05'),
(1003, 1, '2026-10-15'),
(1004, 3, '2026-10-20'),
(1005, 4, '2026-11-01'),
(1006, 5, '2026-11-05'),
(1007, 2, '2026-11-12'),
(1008, 6, '2026-11-18'),
(1009, 1, '2026-12-01'),
(1010, 3, '2026-12-05'),
(1011, 7, '2026-12-10'),
(1012, 8, '2026-12-15'),
(1013, 1, '2026-12-20'),
(1014, 1, '2026-12-21');
GO

-- ORDER ITEMS
INSERT INTO dbo.Order_Items
(OrderItemID, OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1001, 101, 1, 50000),
(2, 1001, 102, 2, 800),
(3, 1002, 104, 1, 7000),
(4, 1003, 103, 2, 1500),
(5, 1003, 106, 10, 100),
(6, 1004, 101, 1, 50000),
(7, 1005, 105, 1, 10000),
(8, 1005, 102, 3, 800),
(9, 1006, 104, 2, 7000),
(10, 1007, 101, 1, 50000),
(11, 1008, 103, 3, 1500),
(12, 1009, 101, 1, 50000),
(13, 1010, 105, 2, 10000),
(14, 1011, 102, 5, 800),
(15, 1012, 106, 20, 100),
(16, 1013, 101, 1, 50000),
(17, 1013, 102, 1, 800),
(18, 1014, 104, 2, 7000);
GO

-- PAYMENTS
-- Orders 1004, 1008, 1013 and 1014 have no payment.
INSERT INTO dbo.Payments
(PaymentID, OrderID, PaymentDate, Amount, PaymentStatus)
VALUES
(1, 1001, '2026-10-01', 51600, 'Paid'),
(2, 1002, '2026-10-05', 7000, 'Paid'),
(3, 1003, '2026-10-15', 4000, 'Paid'),
(4, 1005, '2026-11-01', 12400, 'Paid'),
(5, 1006, '2026-11-05', 14000, 'Paid'),
(6, 1007, '2026-11-12', 50000, 'Paid'),
(7, 1009, '2026-12-01', 50000, 'Paid'),
(8, 1010, '2026-12-05', 20000, 'Paid'),
(9, 1011, '2026-12-10', 4000, 'Paid'),
(10, 1012, '2026-12-15', 2000, 'Paid');
GO

-- VERIFY RECORD COUNTS
SELECT 'Customers' AS TableName, COUNT(*) AS TotalRecords
FROM dbo.Customers
UNION ALL
SELECT 'Products', COUNT(*) FROM dbo.Products
UNION ALL
SELECT 'Orders', COUNT(*) FROM dbo.Orders
UNION ALL
SELECT 'Order_Items', COUNT(*) FROM dbo.Order_Items
UNION ALL
SELECT 'Payments', COUNT(*) FROM dbo.Payments;
GO