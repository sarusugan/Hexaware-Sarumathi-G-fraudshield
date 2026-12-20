
USE RetailSalesDB;

-- CUSTOMERS
INSERT INTO Customers VALUES
(1,'Arun Kumar','Chennai','arun@mail.com'),
(2,'Priya Sharma','Bangalore','priya@mail.com'),
(3,'Karthik Raj','Chennai','karthik@mail.com'),
(4,'Divya S','Mumbai','divya@mail.com'),
(5,'Ravi Kumar','Delhi','ravi@mail.com'),
(6,'Meena Devi','Bangalore','meena@mail.com'),
(7,'Siva Raj','Chennai','siva@mail.com'),
(8,'Anu Priya','Hyderabad','anu@mail.com');

-- PRODUCTS
INSERT INTO Products VALUES
(101,'Laptop','Electronics',50000),
(102,'Mouse','Electronics',800),
(103,'Keyboard','Electronics',1500),
(104,'Office Chair','Furniture',7000),
(105,'Desk','Furniture',10000),
(106,'Notebook','Stationery',100);

-- ORDERS
INSERT INTO Orders VALUES
(1001,1,'2026-10-01'),
(1002,2,'2026-10-05'),
(1003,1,'2026-10-15'),
(1004,3,'2026-10-20'),
(1005,4,'2026-11-01'),
(1006,5,'2026-11-05'),
(1007,2,'2026-11-12'),
(1008,6,'2026-11-18'),
(1009,1,'2026-12-01'),
(1010,3,'2026-12-05'),
(1011,7,'2026-12-10'),
(1012,8,'2026-12-15');

-- ORDER ITEMS
INSERT INTO Order_Items VALUES
(1,1001,101,1,50000),
(2,1001,102,2,800),
(3,1002,104,1,7000),
(4,1003,103,2,1500),
(5,1003,106,10,100),
(6,1004,101,1,50000),
(7,1005,105,1,10000),
(8,1005,102,3,800),
(9,1006,104,2,7000),
(10,1007,101,1,50000),
(11,1008,103,3,1500),
(12,1009,101,1,50000),
(13,1010,105,2,10000),
(14,1011,102,5,800),
(15,1012,106,20,100);

-- PAYMENTS
-- Orders 1004 and 1008 intentionally have no payment.
INSERT INTO Payments VALUES
(1,1001,'2026-10-01',51600,'Paid'),
(2,1002,'2026-10-05',7000,'Paid'),
(3,1003,'2026-10-15',4000,'Paid'),
(4,1005,'2026-11-01',12400,'Paid'),
(5,1006,'2026-11-05',14000,'Paid'),
(6,1007,'2026-11-12',50000,'Paid'),
(7,1009,'2026-12-01',50000,'Paid'),
(8,1010,'2026-12-05',20000,'Paid'),
(9,1011,'2026-12-10',4000,'Paid'),
(10,1012,'2026-12-15',2000,'Paid');

-- VERIFY RECORDS
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
SELECT * FROM Payments;

-- ADDITIONAL TEST DATA
USE RetailSalesDB;

-- Customer with no orders
INSERT INTO Customers VALUES
(9,'Nisha Rao','Pune','nisha@mail.com');

-- Two additional orders for Arun
INSERT INTO Orders VALUES
(1013,1,'2026-12-20'),
(1014,1,'2026-12-21');

INSERT INTO Order_Items VALUES
(16,1013,101,1,50000),
(17,1013,102,1,800),
(18,1014,104,2,7000);

-- No payment records for orders 1013 and 1014.

