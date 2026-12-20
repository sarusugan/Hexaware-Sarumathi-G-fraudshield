USE AirlineBookingDB;

DELIMITER //

CREATE PROCEDURE BookFlightSeat(
    IN p_passenger_id INT,
    IN p_flight_id INT,
    IN p_seat_number VARCHAR(10),
    IN p_fare DECIMAL(10,2)
)
BEGIN
    DECLARE v_seat_id INT DEFAULT NULL;
    DECLARE v_status VARCHAR(20) DEFAULT NULL;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Lock the requested seat
    SELECT seat_id, seat_status
    INTO v_seat_id, v_status
    FROM Seats
    WHERE flight_id = p_flight_id
      AND seat_number = p_seat_number
    FOR UPDATE;

    -- Validate seat availability
    IF v_seat_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat does not exist';
    END IF;

    IF v_status <> 'Available' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat is already booked';
    END IF;

    -- Update seat status
    UPDATE Seats
    SET seat_status = 'Booked'
    WHERE seat_id = v_seat_id;

    -- Insert booking
    INSERT INTO Bookings
    (passenger_id, flight_id, seat_id,
     fare, booking_date, booking_status)
    VALUES
    (p_passenger_id, p_flight_id, v_seat_id,
     p_fare, NOW(), 'Confirmed');

    COMMIT;
END//

DELIMITER ;

-- Test successful booking: seat A4
CALL BookFlightSeat(7,1,'A4',5500);

-- Verify booking
SELECT * FROM Bookings;

-- Verify seat status
SELECT * FROM Seats WHERE seat_number = 'A4';

-- Test already booked seat: this should fail and roll back
CALL BookFlightSeat(8,1,'A1',6000);

--section1
USE AirlineBookingDB;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT seat_id, seat_status
FROM Seats
WHERE flight_id = 3
AND seat_number = 'C1'
FOR UPDATE;

UPDATE Seats
SET seat_status = 'Booked'
WHERE flight_id = 3
AND seat_number = 'C1';

-- Keep this transaction open temporarily.
-- Now execute Session 2.

INSERT INTO Bookings
(passenger_id, flight_id, seat_id,
 fare, booking_date, booking_status)
SELECT 1, 3, seat_id, 4000, NOW(), 'Confirmed'
FROM Seats
WHERE flight_id = 3
AND seat_number = 'C1';

COMMIT;
--section2
USE AirlineBookingDB;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT seat_id, seat_status
FROM Seats
WHERE flight_id = 3
AND seat_number = 'C1'
FOR UPDATE;

-- After Session 1 commits, this session sees Booked.
-- The following condition prevents a second booking.

UPDATE Seats
SET seat_status = 'Booked'
WHERE flight_id = 3
AND seat_number = 'C1'
AND seat_status = 'Available';

SELECT ROW_COUNT() AS seats_updated;

ROLLBACK;
--SERIALIZABLE test
--Repeat the two-session test after changing both sessions to:
SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;