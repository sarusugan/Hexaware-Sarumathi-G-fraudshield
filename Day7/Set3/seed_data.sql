USE RetailReturnsDB;

INSERT INTO Stores VALUES
(1,'Chennai Central','South'),
(2,'Coimbatore Store','South'),
(3,'Bangalore Store','South'),
(4,'Mumbai Store','West'),
(5,'Delhi Store','North'),
(6,'Hyderabad Store','South');

INSERT INTO Customers VALUES
(1,'Arun','Chennai'),
(2,'Priya','Coimbatore'),
(3,'Karthik','Bangalore'),
(4,'Meena','Mumbai'),
(5,'Ravi','Delhi'),
(6,'Divya','Hyderabad'),
(7,'Suresh','Chennai'),
(8,'Nila','Coimbatore');

INSERT INTO Products VALUES
(1,'Laptop','Electronics',50000),
(2,'Mobile','Electronics',20000),
(3,'Headphones','Electronics',3000),
(4,'Office Chair','Furniture',8000),
(5,'Keyboard','Accessories',1500),
(6,'Monitor','Electronics',12000);

INSERT INTO Employees VALUES
(1,'Ramesh',NULL,1),
(2,'Suresh',1,1),
(3,'Meena',NULL,2),
(4,'Karthik',3,2),
(5,'Priya',NULL,3),
(6,'Arun',5,3);

INSERT INTO Sales VALUES
(1,1,1,1,20,'2026-11-01'),
(2,1,2,2,30,'2026-11-05'),
(3,2,1,3,50,'2026-11-10'),
(4,2,3,4,40,'2026-11-12'),
(5,3,2,5,100,'2026-11-15'),
(6,3,3,6,80,'2026-11-20'),
(7,4,1,7,30,'2026-11-22'),
(8,4,2,8,20,'2026-11-25'),
(9,5,3,1,100,'2026-12-01'),
(10,5,4,2,100,'2026-12-05'),
(11,6,4,3,40,'2026-12-10'),
(12,6,5,4,60,'2026-12-12');

INSERT INTO Returns VALUES
(1,1,1,1,2,'2026-12-01','Damaged'),
(2,2,1,2,4,'2026-12-02','Defective'),
(3,3,2,1,2,'2026-12-03','Wrong item'),
(4,4,3,3,6,'2026-12-04','Damaged'),
(5,5,4,1,2,'2026-12-05','Size issue'),
(6,6,5,3,6,'2026-12-06','Defective'),
(7,7,6,4,5,'2026-12-07','Damaged'),
(8,8,2,2,4,'2026-12-08','Not required'),
(9,1,3,1,2,'2026-12-09','Damaged'),
(10,2,4,2,4,'2026-12-10','Wrong item');

INSERT INTO Refunds VALUES
(1,1,50000,'2026-12-02'),
(2,2,50000,'2026-12-03'),
(3,3,20000,'2026-12-04'),
(4,4,3000,'2026-12-05'),
(5,5,8000,'2026-12-06'),
(6,7,12000,'2026-12-08'),
(7,9,3000,'2026-12-10');

INSERT INTO ReturnFeedback VALUES
(1,1,'Quick refund service',5),
(2,2,'Good customer support',4),
(3,3,'Item replacement was easy',4),
(4,4,'Satisfied with service',5),
(5,5,'Refund took time',3),
(6,6,'Product issue resolved',4),
(7,7,'Good service',5),
(8,8,'Waiting for refund',2);