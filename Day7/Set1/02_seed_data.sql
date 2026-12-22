-- DAY 7 - SET 1: SAMPLE DATA
USE LogisticsDB;
GO

INSERT INTO dbo.Hubs (HubID,HubName,City,Region) VALUES
(1,'Chennai Central Hub','Chennai','South'),
(2,'Bengaluru Hub','Bengaluru','South'),
(3,'Mumbai West Hub','Mumbai','West'),
(4,'Delhi North Hub','Delhi','North');

INSERT INTO dbo.Customers (CustomerID,CustomerName,City,Email) VALUES
(101,'Aarav Traders','Chennai','aarav@example.com'),
(102,'Bright Retail','Bengaluru','bright@example.com'),
(103,'Crown Stores','Mumbai','crown@example.com'),
(104,'Delta Supplies','Delhi','delta@example.com'),
(105,'Evergreen Mart','Hyderabad','evergreen@example.com');

INSERT INTO dbo.Carriers (CarrierID,CarrierName,ServiceType) VALUES
(1,'SwiftLine Logistics','Express'),
(2,'BlueDart Connect','Standard'),
(3,'MetroCargo','Economy');

INSERT INTO dbo.Employees (EmployeeID,EmployeeName,JobTitle,ManagerID) VALUES
(1,'Meera Nair','Operations Manager',NULL);
INSERT INTO dbo.Employees (EmployeeID,EmployeeName,JobTitle,ManagerID) VALUES
(2,'Arjun Kumar','Shipment Coordinator',1),
(3,'Divya Rao','Hub Supervisor',1),
(4,'Kiran Shah','Dispatch Executive',2);

INSERT INTO dbo.Shipments
(ShipmentID,TrackingNumber,CustomerID,CarrierID,OriginHubID,DestinationHubID,EmployeeID,
 ShipDate,ExpectedDeliveryDate,ActualDeliveryDate,ShippingCost,ShipmentStatus) VALUES
(1001,'TRK1001',101,1,1,2,2,'2026-11-01','2026-11-04','2026-11-04',450,'Delivered'),
(1002,'TRK1002',102,2,2,1,3,'2026-11-02','2026-11-05','2026-11-09',520,'Delivered'),
(1003,'TRK1003',103,1,3,1,4,'2026-11-03','2026-11-06','2026-11-10',780,'Delivered'),
(1004,'TRK1004',104,3,1,3,2,'2026-11-04','2026-11-08','2026-11-08',390,'Delivered'),
(1005,'TRK1005',101,2,2,3,3,'2026-11-05','2026-11-09','2026-11-12',610,'Delivered'),
(1006,'TRK1006',105,1,3,2,4,'2026-11-06','2026-11-10','2026-11-10',850,'Delivered'),
(1007,'TRK1007',102,3,1,2,2,'2026-11-07','2026-11-11','2026-11-15',430,'Delivered'),
(1008,'TRK1008',103,2,2,1,3,'2026-11-08','2026-11-12',NULL,560,'In Transit'),
(1009,'TRK1009',104,1,3,1,4,'2026-11-09','2026-11-13','2026-11-13',920,'Delivered'),
(1010,'TRK1010',105,3,1,3,2,'2026-11-10','2026-11-14','2026-11-18',410,'Delivered'),
(1011,'TRK1011',101,1,2,1,3,'2026-11-11','2026-11-15','2026-11-15',700,'Delivered'),
(1012,'TRK1012',102,2,3,2,4,'2026-11-12','2026-11-16','2026-11-20',640,'Delivered'),
(1013,'TRK1013',103,3,1,2,2,'2026-11-13','2026-11-17','2026-11-17',480,'Delivered'),
(1014,'TRK1014',104,2,2,3,3,'2026-11-14','2026-11-18','2026-11-18',590,'Delivered'),
(1015,'TRK1015',105,1,3,1,4,'2026-11-15','2026-11-19','2026-11-24',990,'Delivered');

INSERT INTO dbo.DeliveryEvents
(EventID,ShipmentID,EventDateTime,EventType,EventLocation,EventNotes) VALUES
(1,1001,'2026-11-01T08:00:00','Picked Up','Chennai Central Hub','Shipment accepted'),
(2,1001,'2026-11-04T16:00:00','Delivered','Bengaluru Hub','Delivered on time'),
(3,1002,'2026-11-02T09:00:00','Picked Up','Bengaluru Hub','Shipment accepted'),
(4,1002,'2026-11-09T14:00:00','Delivered','Chennai Central Hub','Delivery delayed'),
(5,1003,'2026-11-03T10:00:00','Picked Up','Mumbai West Hub','Shipment accepted'),
(6,1003,'2026-11-10T12:00:00','Delivered','Chennai Central Hub','Delivery delayed'),
(7,1004,'2026-11-04T11:00:00','Picked Up','Chennai Central Hub','Shipment accepted'),
(8,1004,'2026-11-08T13:00:00','Delivered','Mumbai West Hub','Delivered on time'),
(9,1005,'2026-11-05T08:30:00','Picked Up','Bengaluru Hub','Shipment accepted'),
(10,1005,'2026-11-12T15:00:00','Delivered','Mumbai West Hub','Delivery delayed'),
(11,1006,'2026-11-06T09:30:00','Picked Up','Mumbai West Hub','Shipment accepted'),
(12,1006,'2026-11-10T17:00:00','Delivered','Bengaluru Hub','Delivered on time'),
(13,1007,'2026-11-07T10:00:00','Picked Up','Chennai Central Hub','Shipment accepted'),
(14,1007,'2026-11-15T16:00:00','Delivered','Bengaluru Hub','Delivery delayed'),
(15,1008,'2026-11-08T11:00:00','Picked Up','Bengaluru Hub','Shipment accepted'),
(16,1008,'2026-11-12T10:00:00','In Transit','Chennai Central Hub','Awaiting next scan'),
(17,1009,'2026-11-09T08:00:00','Picked Up','Mumbai West Hub','Shipment accepted'),
(18,1009,'2026-11-13T14:00:00','Delivered','Chennai Central Hub','Delivered on time'),
(19,1010,'2026-11-10T09:00:00','Picked Up','Chennai Central Hub','Shipment accepted'),
(20,1010,'2026-11-18T16:00:00','Delivered','Mumbai West Hub','Delivery delayed'),
(21,1011,'2026-11-11T08:00:00','Picked Up','Bengaluru Hub','Shipment accepted'),
(22,1011,'2026-11-15T15:00:00','Delivered','Chennai Central Hub','Delivered on time'),
(23,1012,'2026-11-12T09:00:00','Picked Up','Mumbai West Hub','Shipment accepted'),
(24,1012,'2026-11-20T15:00:00','Delivered','Bengaluru Hub','Delivery delayed'),
(25,1013,'2026-11-13T10:00:00','Picked Up','Chennai Central Hub','Shipment accepted'),
(26,1013,'2026-11-17T13:00:00','Delivered','Bengaluru Hub','Delivered on time'),
(27,1014,'2026-11-14T09:00:00','Picked Up','Bengaluru Hub','Shipment accepted'),
(28,1014,'2026-11-18T16:00:00','Delivered','Mumbai West Hub','Delivered on time'),
(29,1015,'2026-11-15T08:00:00','Picked Up','Mumbai West Hub','Shipment accepted'),
(30,1015,'2026-11-24T17:00:00','Delivered','Chennai Central Hub','Delivery delayed');
GO

-- Check row counts
SELECT 'Hubs' AS TableName, COUNT(*) AS TotalRows FROM dbo.Hubs
UNION ALL SELECT 'Customers', COUNT(*) FROM dbo.Customers
UNION ALL SELECT 'Carriers', COUNT(*) FROM dbo.Carriers
UNION ALL SELECT 'Employees', COUNT(*) FROM dbo.Employees
UNION ALL SELECT 'Shipments', COUNT(*) FROM dbo.Shipments
UNION ALL SELECT 'DeliveryEvents', COUNT(*) FROM dbo.DeliveryEvents;
GO
