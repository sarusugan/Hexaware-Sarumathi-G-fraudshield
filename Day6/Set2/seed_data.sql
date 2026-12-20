
USE InsuranceDB;

-- CUSTOMERS
INSERT INTO Customers VALUES
(1,'Arun Kumar','1985-05-10','Chennai'),
(2,'Priya Sharma','1990-08-12','Bangalore'),
(3,'Karthik Raj','1978-02-15','Chennai'),
(4,'Divya S','1995-04-20','Mumbai'),
(5,'Ravi Kumar','1980-11-25','Delhi'),
(6,'Meena Devi','1988-07-18','Bangalore'),
(7,'Siva Raj','1992-09-09','Chennai'),
(8,'Anu Priya','1983-01-30','Hyderabad');

-- AGENTS
INSERT INTO Agents VALUES
(1,'Ramesh'),
(2,'Suresh'),
(3,'Meena'),
(4,'Kavitha'),
(5,'Vijay');

-- PRODUCTS
INSERT INTO Products VALUES
(1,'Health Insurance'),
(2,'Life Insurance'),
(3,'Vehicle Insurance'),
(4,'Travel Insurance');

-- POLICIES
INSERT INTO Policies VALUES
(101,'POL-1001',1,1,1,'2025-01-01','2027-01-05',12000,'Active'),
(102,'POL-1002',1,2,1,'2025-03-01','2027-01-15',18000,'Active'),
(103,'POL-1003',2,1,2,'2025-02-01','2027-02-10',10000,'Active'),
(104,'POL-1004',3,3,3,'2025-04-01','2027-01-10',15000,'Active'),
(105,'POL-1005',4,4,4,'2025-05-01','2027-03-20',8000,'Active'),
(106,'POL-1006',5,3,5,'2025-06-01','2027-01-25',14000,'Active'),
(107,'POL-1007',6,1,2,'2025-07-01','2027-04-10',11000,'Active'),
(108,'POL-1008',7,2,3,'2025-08-01','2027-02-15',20000,'Expired'),
(109,'POL-1009',8,4,4,'2025-09-01','2027-05-10',9000,'Active'),
(110,'POL-1010',2,3,5,'2026-01-01','2027-01-12',16000,'Active'),
(111,'POL-1011',3,1,1,'2026-02-01','2027-01-18',13000,'Active'),
(112,'POL-1012',5,2,2,'2026-03-01','2027-06-30',22000,'Active');

-- CLAIMS
INSERT INTO Claims VALUES
(1,101,'2026-04-01','2026-04-10',5000,'Settled','Medical'),
(2,103,'2026-05-01','2026-05-15',3000,'Settled','Medical'),
(3,104,'2026-06-01','2026-06-20',8000,'Settled','Accident'),
(4,106,'2026-07-01',NULL,6000,'Pending','Accident'),
(5,108,'2026-08-01','2026-08-12',4000,'Settled','Travel'),
(6,110,'2026-09-01',NULL,7000,'Under Review','Vehicle'),
(7,111,'2026-10-01','2026-10-08',2000,'Settled','Medical'),
(8,112,'2026-11-01',NULL,9000,'Pending','Life');
USE InsuranceDB;

SELECT 'Customers' AS TableName, COUNT(*) AS Total FROM Customers
UNION ALL
SELECT 'Agents', COUNT(*) FROM Agents
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Policies', COUNT(*) FROM Policies
UNION ALL
SELECT 'Claims', COUNT(*) FROM Claims;