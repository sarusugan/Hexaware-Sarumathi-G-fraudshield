USE AirlineBookingDB;

INSERT INTO Flights VALUES
(1,'AI101','Chennai','Delhi','2026-12-25'),
(2,'AI202','Bangalore','Mumbai','2026-12-26'),
(3,'AI303','Chennai','Hyderabad','2026-12-27');

INSERT INTO Passengers VALUES
(1,'Arun'),
(2,'Priya'),
(3,'Karthik'),
(4,'Meena'),
(5,'Ravi'),
(6,'Divya'),
(7,'Suresh'),
(8,'Nila');

INSERT INTO Seats VALUES
(1,1,'A1','Available'),
(2,1,'A2','Available'),
(3,1,'A3','Available'),
(4,1,'A4','Available'),
(5,2,'B1','Available'),
(6,2,'B2','Available'),
(7,2,'B3','Available'),
(8,3,'C1','Available');

INSERT INTO Bookings
(passenger_id,flight_id,seat_id,fare,booking_date,booking_status)
VALUES
(1,1,1,5000,'2026-12-10 10:00:00','Confirmed'),
(2,1,2,6000,'2026-12-10 11:00:00','Confirmed'),
(3,1,3,6000,'2026-12-11 09:00:00','Confirmed'),
(4,2,5,4500,'2026-12-12 10:00:00','Confirmed'),
(5,2,6,7000,'2026-12-12 11:00:00','Confirmed'),
(6,2,7,7000,'2026-12-13 12:00:00','Confirmed');

UPDATE Seats
SET seat_status = 'Booked'
WHERE seat_id IN (1,2,3,5,6,7);