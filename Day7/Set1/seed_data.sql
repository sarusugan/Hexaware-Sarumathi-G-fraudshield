USE LogisticsDB;

INSERT INTO hubs VALUES
(1,'Chennai Hub','Chennai'),
(2,'Bangalore Hub','Bangalore'),
(3,'Mumbai Hub','Mumbai'),
(4,'Delhi Hub','Delhi'),
(5,'Hyderabad Hub','Hyderabad'),
(6,'Kochi Hub','Kochi');

INSERT INTO carriers VALUES
(1,'BlueDart'),
(2,'DTDC'),
(3,'Delhivery'),
(4,'FedEx');

INSERT INTO customers VALUES
(101,'Arun','Chennai'),
(102,'Priya','Bangalore'),
(103,'Karthik','Mumbai'),
(104,'Meena','Delhi'),
(105,'Ravi','Hyderabad'),
(106,'Divya','Chennai'),
(107,'Suresh','Kochi'),
(108,'Anitha','Mumbai');

INSERT INTO employees VALUES
(1,'Ramesh',NULL,1),
(2,'Suresh',1,1),
(3,'Priya',1,2),
(4,'Karthik',2,3),
(5,'Meena',2,4),
(6,'Vijay',3,5);

INSERT INTO shipments VALUES
(1001,101,1,1,2,2,500,'2026-11-01','2026-11-03','2026-11-06'),
(1002,102,2,2,3,3,750,'2026-11-02','2026-11-05','2026-11-05'),
(1003,103,1,3,4,4,900,'2026-11-03','2026-11-06','2026-11-10'),
(1004,104,3,4,1,5,600,'2026-11-04','2026-11-07','2026-11-07'),
(1005,105,2,5,1,6,450,'2026-11-05','2026-11-08','2026-11-12'),
(1006,106,4,1,3,2,800,'2026-11-06','2026-11-09','2026-11-09'),
(1007,107,3,2,4,3,550,'2026-11-07','2026-11-10','2026-11-10'),
(1008,108,1,3,5,4,700,'2026-11-08','2026-11-11','2026-11-15'),
(1009,101,2,1,4,2,650,'2026-11-09','2026-11-12','2026-11-12'),
(1010,102,4,2,5,3,850,'2026-11-10','2026-11-13','2026-11-17'),
(1011,103,1,3,2,4,400,'2026-11-11','2026-11-14','2026-11-14'),
(1012,104,3,4,5,5,950,'2026-11-12','2026-11-15','2026-11-20');

INSERT INTO delivery_events VALUES
(1,1001,'Picked Up','2026-11-01 09:00:00','Shipment collected'),
(2,1001,'Delivered','2026-11-06 15:00:00','Delivered late'),
(3,1002,'Delivered','2026-11-05 14:00:00','Delivered on time'),
(4,1003,'Delivered','2026-11-10 16:00:00','Delayed'),
(5,1004,'Delivered','2026-11-07 12:00:00','On time'),
(6,1005,'Delivered','2026-11-12 18:00:00','Delayed'),
(7,1006,'Delivered','2026-11-09 11:00:00','On time'),
(8,1007,'Delivered','2026-11-10 13:00:00','On time'),
(9,1008,'Delivered','2026-11-15 17:00:00','Delayed'),
(10,1009,'Delivered','2026-11-12 10:00:00','On time'),
(11,1010,'Delivered','2026-11-17 16:00:00','Delayed'),
(12,1011,'Delivered','2026-11-14 12:00:00','On time');