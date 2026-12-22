-- DAY 7 - SET 3: SAMPLE DATA
USE RetailReturnsDB;
GO

INSERT INTO dbo.Customers (CustomerID,CustomerName,City,Email) VALUES
(101,'Aarav Kumar','Chennai','aarav@example.com'),
(102,'Priya Sharma','Bengaluru','priya@example.com'),
(103,'Karthik Raj','Chennai','karthik@example.com'),
(104,'Meena Devi','Mumbai','meena@example.com'),
(105,'Ravi Kumar','Delhi','ravi@example.com'),
(106,'Nila Prakash','Coimbatore','nila@example.com'),
(107,'Suresh Babu','Bengaluru','suresh@example.com'),
(108,'Divya S','Mumbai','divya@example.com');

INSERT INTO dbo.Products (ProductID,ProductName,Category,UnitPrice) VALUES
(1,'Wireless Mouse','Electronics',800),
(2,'Keyboard','Electronics',1500),
(3,'Office Chair','Furniture',6000),
(4,'Desk Lamp','Home',1200),
(5,'Water Bottle','Accessories',500),
(6,'Headphones','Electronics',2500),
(7,'Backpack','Accessories',1800),
(8,'Notebook Set','Stationery',300);

INSERT INTO dbo.Stores (StoreID,StoreName,City,Region) VALUES
(1,'Chennai Central Store','Chennai','South'),
(2,'Bengaluru Mall Store','Bengaluru','South'),
(3,'Mumbai City Store','Mumbai','West'),
(4,'Delhi Market Store','Delhi','North'),
(5,'Coimbatore Town Store','Coimbatore','South');

INSERT INTO dbo.Employees (EmployeeID,EmployeeName,JobTitle,StoreID,ManagerID) VALUES
(1,'Meera Nair','Store Manager',1,NULL),
(2,'Arjun Kumar','Sales Associate',1,1),
(3,'Divya Rao','Store Manager',2,NULL),
(4,'Kiran Shah','Sales Associate',2,3),
(5,'Farah Khan','Store Manager',3,NULL),
(6,'Vikram Das','Sales Associate',3,5),
(7,'Anita Roy','Store Manager',4,NULL),
(8,'Ramesh Iyer','Sales Associate',4,7),
(9,'Kavitha M','Store Manager',5,NULL);

INSERT INTO dbo.Sales
(SaleID,CustomerID,ProductID,StoreID,EmployeeID,SaleDate,Quantity,UnitPrice) VALUES
(1001,101,1,1,2,'2026-10-01',10,800),
(1002,102,2,2,4,'2026-10-02',8,1500),
(1003,103,3,1,2,'2026-10-03',5,6000),
(1004,104,4,3,6,'2026-10-04',10,1200),
(1005,105,5,4,8,'2026-10-05',20,500),
(1006,106,6,5,9,'2026-10-06',6,2500),
(1007,107,7,2,4,'2026-10-07',10,1800),
(1008,108,8,3,6,'2026-10-08',30,300),
(1009,101,2,1,2,'2026-10-09',4,1500),
(1010,102,1,2,4,'2026-10-10',12,800),
(1011,103,6,1,2,'2026-10-11',5,2500),
(1012,104,3,3,6,'2026-10-12',4,6000),
(1013,105,4,4,8,'2026-10-13',15,1200),
(1014,106,5,5,9,'2026-10-14',25,500),
(1015,107,1,2,4,'2026-10-15',10,800),
(1016,108,7,3,6,'2026-10-16',8,1800),
(1017,101,8,1,2,'2026-10-17',40,300),
(1018,102,3,2,4,'2026-10-18',3,6000),
(1019,103,4,1,2,'2026-10-19',8,1200),
(1020,104,2,3,6,'2026-10-20',6,1500),
(1021,105,6,4,8,'2026-10-21',4,2500),
(1022,106,7,5,9,'2026-10-22',6,1800),
(1023,107,5,2,4,'2026-10-23',15,500),
(1024,108,1,3,6,'2026-10-24',8,800),
(1025,101,3,1,2,'2026-10-25',2,6000),
(1026,102,4,2,4,'2026-10-26',10,1200),
(1027,103,5,1,2,'2026-10-27',12,500),
(1028,104,6,3,6,'2026-10-28',3,2500),
(1029,105,7,4,8,'2026-10-29',5,1800),
(1030,106,8,5,9,'2026-10-30',20,300);

INSERT INTO dbo.Returns (ReturnID,SaleID,ReturnDate,ReturnQuantity,ReturnReason) VALUES
(1,1001,'2026-10-08',2,'Defective'),
(2,1002,'2026-10-09',1,'Wrong item'),
(3,1003,'2026-10-10',1,'Damaged'),
(4,1004,'2026-10-11',2,'Changed mind'),
(5,1005,'2026-10-12',3,'Defective'),
(6,1006,'2026-10-13',1,'Damaged'),
(7,1007,'2026-10-14',2,'Wrong size'),
(8,1008,'2026-10-15',4,'Damaged'),
(9,1009,'2026-10-16',1,'Defective'),
(10,1010,'2026-10-17',2,'Wrong item'),
(11,1011,'2026-10-18',1,'Damaged'),
(12,1012,'2026-10-19',1,'Changed mind'),
(13,1013,'2026-10-20',2,'Defective'),
(14,1014,'2026-10-21',5,'Damaged'),
(15,1015,'2026-10-22',1,'Wrong item'),
(16,1016,'2026-10-23',2,'Defective'),
(17,1017,'2026-10-24',5,'Damaged'),
(18,1018,'2026-10-25',1,'Wrong size'),
(19,1019,'2026-10-26',2,'Defective'),
(20,1020,'2026-10-27',1,'Damaged');

-- Deliberately include a NULL ReturnID in one unrelated audit staging row is not used.
-- Refunds: returns 1-15 have refunds; returns 16-20 have no refund.
INSERT INTO dbo.Refunds (RefundID,ReturnID,RefundDate,RefundAmount,RefundMethod) VALUES
(501,1,'2026-10-09',1600,'UPI'),
(502,2,'2026-10-10',1500,'Card'),
(503,3,'2026-10-11',6000,'UPI'),
(504,4,'2026-10-12',2400,'Card'),
(505,5,'2026-10-13',1500,'UPI'),
(506,6,'2026-10-14',2500,'Card'),
(507,7,'2026-10-15',3600,'UPI'),
(508,8,'2026-10-16',1200,'Card'),
(509,9,'2026-10-17',1500,'UPI'),
(510,10,'2026-10-18',1600,'Card'),
(511,11,'2026-10-19',2500,'UPI'),
(512,12,'2026-10-20',6000,'Card'),
(513,13,'2026-10-21',2400,'UPI'),
(514,14,'2026-10-22',2500,'Card'),
(515,15,'2026-10-23',800,'UPI');
GO

SELECT 'Customers' AS TableName,COUNT(*) AS RowsCount FROM dbo.Customers
UNION ALL SELECT 'Products',COUNT(*) FROM dbo.Products
UNION ALL SELECT 'Stores',COUNT(*) FROM dbo.Stores
UNION ALL SELECT 'Employees',COUNT(*) FROM dbo.Employees
UNION ALL SELECT 'Sales',COUNT(*) FROM dbo.Sales
UNION ALL SELECT 'Returns',COUNT(*) FROM dbo.Returns
UNION ALL SELECT 'Refunds',COUNT(*) FROM dbo.Refunds;
GO
