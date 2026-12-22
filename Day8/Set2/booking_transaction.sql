/*
Day 8 Set 2 - Task 1 and Task 2 concurrency test instructions
Run 00_setup.sql first.
This file provides a safe booking transaction and a two-session simulation.
*/
USE AirlineSeatBookingLab;
GO

/* TASK 1: Atomic booking transaction.
   Change @SeatNumber and @PassengerID for another test.
*/
DECLARE
    @FlightID INT = 501,
    @SeatNumber VARCHAR(5) = '1A',
    @PassengerID INT = 5,
    @Fare DECIMAL(10,2) = 6100.00,
    @SeatID INT,
    @SeatStatus VARCHAR(12),
    @BookingRef UNIQUEIDENTIFIER = NEWID();

BEGIN TRY
    BEGIN TRANSACTION;

    -- Lock the seat row so a competing booking cannot pass the availability check.
    SELECT @SeatID = SeatID, @SeatStatus = SeatStatus
    FROM dbo.Seat WITH (UPDLOCK, HOLDLOCK)
    WHERE FlightID = @FlightID AND SeatNumber = @SeatNumber;

    IF @SeatID IS NULL
        THROW 52001, 'Selected seat does not exist for this flight.', 1;

    IF @SeatStatus <> 'AVAILABLE'
        THROW 52002, 'Selected seat is not available.', 1;

    IF NOT EXISTS (SELECT 1 FROM dbo.Passenger WHERE PassengerID = @PassengerID)
        THROW 52003, 'Passenger does not exist.', 1;

    IF @Fare <= 0
        THROW 52004, 'Fare must be greater than zero.', 1;

    -- Insert booking and update seat in the same transaction.
    INSERT dbo.Booking(BookingRef, FlightID, SeatID, PassengerID, Fare, BookingStatus)
    VALUES (@BookingRef, @FlightID, @SeatID, @PassengerID, @Fare, 'CONFIRMED');

    UPDATE dbo.Seat
       SET SeatStatus = 'BOOKED'
       WHERE FlightID = @FlightID AND SeatID = @SeatID AND SeatStatus = 'AVAILABLE';

    IF @@ROWCOUNT <> 1
        THROW 52005, 'Seat status update failed; booking will be rolled back.', 1;

    COMMIT TRANSACTION;
    PRINT CONCAT('Booking successful. Reference: ', CONVERT(VARCHAR(36), @BookingRef));
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    PRINT CONCAT('Booking failed and transaction rolled back: ', ERROR_MESSAGE());
END CATCH;
GO

-- Verify the booking and seat state.
SELECT b.BookingID, b.BookingRef, f.FlightNumber, p.PassengerName,
       s.SeatNumber, s.SeatStatus, b.Fare, b.BookedAt
FROM dbo.Booking b
JOIN dbo.Flight f ON f.FlightID=b.FlightID
JOIN dbo.Passenger p ON p.PassengerID=b.PassengerID
JOIN dbo.Seat s ON s.FlightID=b.FlightID AND s.SeatID=b.SeatID
WHERE b.BookingRef IS NOT NULL
ORDER BY b.BookingID DESC;
GO

/*
TASK 2: TWO-SESSION CONCURRENCY SIMULATION
Use TWO SSMS query windows connected to AirlineSeatBookingLab.
Use a seat not already booked, e.g. seat 2C after adding it, or reset seat 1A
using the reset block at the bottom after all earlier tests.

For an easy repeatable demonstration, add a dedicated concurrency seat:
*/
IF NOT EXISTS (SELECT 1 FROM dbo.Seat WHERE FlightID=501 AND SeatNumber='9Z')
    INSERT dbo.Seat(SeatID, FlightID, SeatNumber, SeatStatus)
    VALUES (1099, 501, '9Z', 'AVAILABLE');
GO

/*
TEST A - READ COMMITTED (default)
---------------------------------
SESSION A: run this first and leave it running during WAITFOR.
*/
-- SESSION A SCRIPT (READ COMMITTED)
-- USE AirlineSeatBookingLab;
-- SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- BEGIN TRANSACTION;
-- DECLARE @SeatA INT;
-- SELECT @SeatA=SeatID
-- FROM dbo.Seat
-- WHERE FlightID=501 AND SeatNumber='9Z' AND SeatStatus='AVAILABLE';
-- IF @SeatA IS NULL THROW 52101, 'Session A: seat unavailable.', 1;
-- INSERT dbo.Booking(FlightID,SeatID,PassengerID,Fare,BookingStatus)
-- VALUES (501,@SeatA,1,7000.00,'CONFIRMED');
-- UPDATE dbo.Seat SET SeatStatus='BOOKED' WHERE SeatID=@SeatA;
-- WAITFOR DELAY '00:00:15';
-- COMMIT TRANSACTION;

-- SESSION B SCRIPT (start within Session A's 15-second wait)
-- USE AirlineSeatBookingLab;
-- SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
-- BEGIN TRY
--   BEGIN TRANSACTION;
--   DECLARE @SeatB INT;
--   SELECT @SeatB=SeatID
--   FROM dbo.Seat WITH (UPDLOCK, HOLDLOCK)
--   WHERE FlightID=501 AND SeatNumber='9Z' AND SeatStatus='AVAILABLE';
--   IF @SeatB IS NULL THROW 52102, 'Session B: seat was already reserved.', 1;
--   INSERT dbo.Booking(FlightID,SeatID,PassengerID,Fare,BookingStatus)
--   VALUES (501,@SeatB,2,7000.00,'CONFIRMED');
--   UPDATE dbo.Seat SET SeatStatus='BOOKED' WHERE SeatID=@SeatB;
--   COMMIT TRANSACTION;
-- END TRY
-- BEGIN CATCH
--   IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
--   PRINT CONCAT('Session B outcome: ',ERROR_MESSAGE());
-- END CATCH;

-- Expected: Session A succeeds. Session B waits for the seat lock; after A
-- commits, B rechecks the predicate and finds no AVAILABLE seat, so B fails.
-- This script intentionally uses UPDLOCK,HOLDLOCK in both sessions to make
-- the check-and-book operation safe under READ COMMITTED.

 /*
TEST B - SERIALIZABLE
---------------------
Reset the seat first (only when no test session is running):
UPDATE dbo.Seat SET SeatStatus='AVAILABLE'
WHERE FlightID=501 AND SeatNumber='9Z';
DELETE b
FROM dbo.Booking b
JOIN dbo.Seat s ON s.FlightID=b.FlightID AND s.SeatID=b.SeatID
WHERE s.FlightID=501 AND s.SeatNumber='9Z';
GO

Repeat the same Session A / Session B scripts, changing each:
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
to:
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

Remove the UPDLOCK,HOLDLOCK hints for this SERIALIZABLE version if you want
to observe the isolation level itself protecting the key range. Keep the
availability predicate and transaction open through the insert/update.

Expected: Session A obtains serializable key-range protection and books the
seat. Session B blocks on the same seat/key range. After A commits, B resumes,
sees the seat is no longer AVAILABLE and fails. Only one booking is committed.

The unique constraint UQ_Booking_FlightSeat is a final integrity safeguard
against two confirmed rows for the same flight/seat. The application transaction
and seat-status update are still required to keep the seat and booking tables
consistent.

OPTIONAL RESET FOR REPEATING TASK 1
-----------------------------------
-- DELETE b FROM dbo.Booking b
-- JOIN dbo.Seat s ON s.FlightID=b.FlightID AND s.SeatID=b.SeatID
-- WHERE s.FlightID=501 AND s.SeatNumber='1A';
-- UPDATE dbo.Seat SET SeatStatus='AVAILABLE'
-- WHERE FlightID=501 AND SeatNumber='1A';
GO
