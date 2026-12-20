USE RetailReservationDB;

INSERT INTO Products VALUES
(1,'Laptop','Electronics',50000,20),
(2,'Mobile','Electronics',20000,15),
(3,'Headphones','Electronics',3000,8),
(4,'Office Chair','Furniture',8000,25),
(5,'Office Table','Furniture',12000,10),
(6,'Notebook','Stationery',100,100),
(7,'Pen','Stationery',20,50),
(8,'Keyboard','Electronics',1500,5);

INSERT INTO Customers VALUES
(1,'Arun','Chennai'),
(2,'Priya','Coimbatore'),
(3,'Karthik','Bangalore'),
(4,'Meena','Mumbai'),
(5,'Ravi','Delhi');

INSERT INTO Orders
(customer_id, order_date, order_status, total_amount)
VALUES
(1,'2026-10-05','Completed',53000),
(2,'2026-10-15','Completed',20000),
(3,'2026-11-03','Completed',23000),
(4,'2026-11-18','Completed',16000),
(1,'2026-12-02','Completed',50000),
(5,'2026-12-10','Completed',3000),
(2,'2026-12-15','Completed',12000);

INSERT INTO Order_Items
(order_id, product_id, quantity, unit_price)
VALUES
(1,1,1,50000),
(1,3,1,3000),
(2,2,1,20000),
(3,2,1,20000),
(3,8,2,1500),
(4,4,2,8000),
(5,1,1,50000),
(6,3,1,3000),
(7,5,1,12000);