USE AirlineBookingDB;

-- Q1. Passenger ranking using RANK and DENSE_RANK
SELECT
    f.flight_number,
    p.passenger_name,
    b.fare,

    RANK() OVER (
        PARTITION BY b.flight_id
        ORDER BY b.fare DESC
    ) AS fare_rank,

    DENSE_RANK() OVER (
        PARTITION BY b.flight_id
        ORDER BY b.fare DESC
    ) AS dense_fare_rank

FROM Bookings b
JOIN Passengers p
    ON b.passenger_id = p.passenger_id
JOIN Flights f
    ON b.flight_id = f.flight_id
WHERE b.booking_status = 'Confirmed'
ORDER BY f.flight_number, b.fare DESC;


-- Q2. CTE-based ranking and running revenue
WITH FlightRevenue AS (
    SELECT
        b.booking_id,
        b.flight_id,
        p.passenger_name,
        b.fare,
        b.booking_date,

        RANK() OVER (
            PARTITION BY b.flight_id
            ORDER BY b.fare DESC
        ) AS fare_rank,

        DENSE_RANK() OVER (
            PARTITION BY b.flight_id
            ORDER BY b.fare DESC
        ) AS dense_fare_rank,

        SUM(b.fare) OVER (
            PARTITION BY b.flight_id
            ORDER BY b.booking_date, b.booking_id
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS running_revenue

    FROM Bookings b
    JOIN Passengers p
        ON b.passenger_id = p.passenger_id
    WHERE b.booking_status = 'Confirmed'
)
SELECT *
FROM FlightRevenue
ORDER BY flight_id, booking_date;