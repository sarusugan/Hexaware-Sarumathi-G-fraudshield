-- DAY 6 - SET 3: SAMPLE DATA
-- Run after 01_schema.sql.

USE TelecomDB;
GO

INSERT INTO dbo.plans (plan_id, plan_name, data_limit_gb, monthly_fee) VALUES
(1,'Basic 10GB',10,399),
(2,'Smart 25GB',25,599),
(3,'Premium 50GB',50,899),
(4,'Unlimited',100,1299);

INSERT INTO dbo.subscribers
(subscriber_id, subscriber_name, phone_number, circle_name, plan_id) VALUES
(101,'Arun Kumar','9000000001','Chennai',1),
(102,'Priya Sharma','9000000002','Chennai',2),
(103,'Karthik Raj','9000000003','Bangalore',3),
(104,'Meena Devi','9000000004','Bangalore',1),
(105,'Ravi Kumar','9000000005','Mumbai',4),
(106,'Divya S','9000000006','Chennai',2),
(107,'Suresh B','9000000007','Hyderabad',3),
(108,'Anitha R','9000000008','Mumbai',1),
(109,'Vijay M','9000000009','Hyderabad',4),
(110,'Nila P','9000000010','Chennai',2);

INSERT INTO dbo.call_records
(call_id, subscriber_id, call_date, duration_minutes, data_used_gb) VALUES
(1,101,'2026-11-02T08:10:00',12,2.500),
(2,101,'2026-11-15T10:20:00',18,3.000),
(3,102,'2026-11-08T12:00:00',25,8.000),
(4,102,'2026-12-03T09:00:00',30,12.000),
(5,103,'2026-11-11T14:30:00',45,20.000),
(6,103,'2026-12-10T16:00:00',35,32.000),
(7,104,'2026-12-01T11:00:00',10,4.000),
(8,105,'2026-11-20T19:00:00',60,35.000),
(9,105,'2026-12-12T20:00:00',55,40.000),
(10,106,'2026-12-05T07:30:00',22,9.000),
(11,107,'2026-12-07T08:00:00',40,28.000),
(12,108,'2026-11-25T18:00:00',15,5.000),
(13,109,'2026-12-14T21:00:00',70,60.000);
-- Subscriber 110 (Nila P) intentionally has no usage record.

INSERT INTO dbo.invoices
(invoice_id, subscriber_id, invoice_date, due_date, invoice_amount, payment_status) VALUES
(5001,101,'2026-10-01','2026-10-16',399,'Paid'),
(5002,102,'2026-10-01','2026-10-16',599,'Paid'),
(5003,103,'2026-11-01','2026-11-16',899,'Paid'),
(5004,104,'2026-11-01','2026-11-16',399,'Overdue'),
(5005,105,'2026-11-01','2026-11-16',1299,'Overdue'),
(5006,106,'2026-12-01','2026-12-16',599,'Unpaid'),
(5007,107,'2026-12-01','2026-12-16',899,'Unpaid'),
(5008,108,'2026-12-01','2026-12-16',399,'Paid'),
(5009,109,'2026-12-01','2026-12-16',1299,'Unpaid'),
(5010,110,'2026-12-01','2026-12-16',599,'Unpaid');
GO

-- Verify row counts
SELECT 'plans' AS table_name, COUNT(*) AS total_rows FROM dbo.plans
UNION ALL SELECT 'subscribers', COUNT(*) FROM dbo.subscribers
UNION ALL SELECT 'call_records', COUNT(*) FROM dbo.call_records
UNION ALL SELECT 'invoices', COUNT(*) FROM dbo.invoices;
GO
