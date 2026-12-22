/*
Day 8 Set 2 - Airline Seat Booking
SQL Server 2025 / T-SQL
Supporting setup: creates practice database, flights, seats, passengers and bookings.
*/
IF DB_ID(N'AirlineSeatBookingLab') IS NULL
    CREATE DATABASE AirlineSeatBookingLab;
GO
USE AirlineSeatBookingLab;
GO

IF OBJECT_ID(N'dbo.Booking', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Booking
    (
        BookingID BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Booking PRIMARY KEY,
        BookingRef UNIQUEIDENTIFIER NOT NULL CONSTRAINT DF_Booking_Ref DEFAULT NEWID(),
        FlightID INT NOT NULL,
        SeatID INT NOT NULL,
        PassengerID INT NOT NULL,
        Fare DECIMAL(10,2) NOT NULL,
        BookingStatus VARCHAR(12) NOT NULL CONSTRAINT DF_Booking_Status DEFAULT 'CONFIRMED',
        BookedAt DATETIME2(0) NOT NULL CONSTRAINT DF_Booking_Date DEFAULT SYSUTCDATETIME(),
        CONSTRAINT UQ_Booking_Ref UNIQUE (BookingRef),
        CONSTRAINT UQ_Booking_FlightSeat UNIQUE (FlightID, SeatID),
        CONSTRAINT CK_Booking_Fare CHECK (Fare > 0),
        CONSTRAINT CK_Booking_Status CHECK (BookingStatus IN ('CONFIRMED','CANCELLED'))
    );
END;
GO

IF OBJECT_ID(N'dbo.Passenger', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Passenger
    (
        PassengerID INT NOT NULL CONSTRAINT PK_Passenger PRIMARY KEY,
        PassengerName NVARCHAR(100) NOT NULL,
        Email NVARCHAR(150) NOT NULL CONSTRAINT UQ_Passenger_Email UNIQUE
    );
END;
GO

IF OBJECT_ID(N'dbo.Flight', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Flight
    (
        FlightID INT NOT NULL CONSTRAINT PK_Flight PRIMARY KEY,
        FlightNumber VARCHAR(10) NOT NULL CONSTRAINT UQ_Flight_Number UNIQUE,
        Origin VARCHAR(60) NOT NULL,
        Destination VARCHAR(60) NOT NULL,
        DepartureTime DATETIME2(0) NOT NULL
    );
END;
GO

IF OBJECT_ID(N'dbo.Seat', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Seat
    (
        SeatID INT NOT NULL CONSTRAINT PK_Seat PRIMARY KEY,
        FlightID INT NOT NULL,
        SeatNumber VARCHAR(5) NOT NULL,
        SeatStatus VARCHAR(12) NOT NULL,
        CONSTRAINT FK_Seat_Flight FOREIGN KEY (FlightID) REFERENCES dbo.Flight(FlightID),
        CONSTRAINT UQ_Seat_FlightSeatNumber UNIQUE (FlightID, SeatNumber),
        CONSTRAINT UQ_Seat_FlightSeatID UNIQUE (FlightID, SeatID),
        CONSTRAINT CK_Seat_Status CHECK (SeatStatus IN ('AVAILABLE','BOOKED','BLOCKED'))
    );
END;
GO

-- Add foreign keys after both referenced tables exist.
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_Booking_Flight')
    ALTER TABLE dbo.Booking ADD CONSTRAINT FK_Booking_Flight
        FOREIGN KEY (FlightID) REFERENCES dbo.Flight(FlightID);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_Booking_Seat')
    ALTER TABLE dbo.Booking ADD CONSTRAINT FK_Booking_Seat
        FOREIGN KEY (FlightID, SeatID) REFERENCES dbo.Seat(FlightID, SeatID);
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = N'FK_Booking_Passenger')
    ALTER TABLE dbo.Booking ADD CONSTRAINT FK_Booking_Passenger
        FOREIGN KEY (PassengerID) REFERENCES dbo.Passenger(PassengerID);
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Flight WHERE FlightID = 501)
    INSERT dbo.Flight(FlightID, FlightNumber, Origin, Destination, DepartureTime)
    VALUES (501, 'HX501', 'Chennai', 'Bengaluru', '2027-01-15T09:00:00');

IF NOT EXISTS (SELECT 1 FROM dbo.Passenger WHERE PassengerID = 1)
    INSERT dbo.Passenger(PassengerID, PassengerName, Email)
    VALUES
      (1, N'Aarav Kumar', 'aarav@example.test'),
      (2, N'Diya Sharma', 'diya@example.test'),
      (3, N'Rahul Nair', 'rahul@example.test'),
      (4, N'Meera Iyer', 'meera@example.test'),
      (5, N'Kabir Das', 'kabir@example.test');

IF NOT EXISTS (SELECT 1 FROM dbo.Seat WHERE SeatID = 1001)
    INSERT dbo.Seat(SeatID, FlightID, SeatNumber, SeatStatus)
    VALUES
      (1001, 501, '1A', 'AVAILABLE'),
      (1002, 501, '1B', 'AVAILABLE'),
      (1003, 501, '1C', 'AVAILABLE'),
      (1004, 501, '2A', 'AVAILABLE'),
      (1005, 501, '2B', 'AVAILABLE');

-- Ranking practice records on seats other than seat 1A, used by concurrency test.
IF NOT EXISTS (SELECT 1 FROM dbo.Booking WHERE BookingRef = '11111111-1111-1111-1111-111111111111')
BEGIN
    INSERT dbo.Booking(BookingRef, FlightID, SeatID, PassengerID, Fare, BookingStatus, BookedAt)
    VALUES
      ('11111111-1111-1111-1111-111111111111',501,1002,1,4500.00,'CONFIRMED','2026-12-01T10:00:00'),
      ('22222222-2222-2222-2222-222222222222',501,1003,2,5200.00,'CONFIRMED','2026-12-02T10:00:00'),
      ('33333333-3333-3333-3333-333333333333',501,1004,3,5200.00,'CONFIRMED','2026-12-03T10:00:00'),
      ('44444444-4444-4444-4444-444444444444',501,1005,4,3900.00,'CONFIRMED','2026-12-04T10:00:00');
    UPDATE dbo.Seat SET SeatStatus = 'BOOKED'
    WHERE FlightID = 501 AND SeatID IN (1002,1003,1004,1005);
END;
GO

SELECT f.FlightNumber, s.SeatNumber, s.SeatStatus
FROM dbo.Seat s JOIN dbo.Flight f ON f.FlightID=s.FlightID
ORDER BY s.SeatNumber;

SELECT b.BookingID, f.FlightNumber, p.PassengerName, s.SeatNumber, b.Fare
FROM dbo.Booking b
JOIN dbo.Flight f ON f.FlightID=b.FlightID
JOIN dbo.Passenger p ON p.PassengerID=b.PassengerID
JOIN dbo.Seat s ON s.SeatID=b.SeatID AND s.FlightID=b.FlightID
ORDER BY b.BookingID;
GO
