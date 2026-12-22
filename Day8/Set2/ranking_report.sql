/*
Day 8 Set 2 - Tasks 3 and 4
Rank passengers by fare per flight using RANK and DENSE_RANK.
CTE rewrite adds running revenue total per flight.
*/
USE AirlineSeatBookingLab;
GO

-- Task 3: Direct ranked report.
SELECT
    f.FlightNumber,
    p.PassengerName,
    b.Fare,
    RANK() OVER
      (PARTITION BY b.FlightID ORDER BY b.Fare DESC) AS FareRank,
    DENSE_RANK() OVER
      (PARTITION BY b.FlightID ORDER BY b.Fare DESC) AS DenseFareRank
FROM dbo.Booking b
JOIN dbo.Flight f ON f.FlightID=b.FlightID
JOIN dbo.Passenger p ON p.PassengerID=b.PassengerID
WHERE b.BookingStatus='CONFIRMED'
ORDER BY f.FlightNumber, b.Fare DESC, p.PassengerName;
GO

/*
Explanation:
- RANK assigns the same rank to tied fares and leaves a gap after a tie.
  Example fares 5200, 5200, 4500 receive ranks 1, 1, 3.
- DENSE_RANK assigns the same rank to tied fares but does not leave a gap.
  The same fares receive dense ranks 1, 1, 2.
*/

-- Task 4: CTE rewrite plus cumulative/running revenue per flight.
;WITH PassengerFareRanking AS
(
    SELECT
        b.BookingID,
        b.FlightID,
        f.FlightNumber,
        p.PassengerName,
        b.Fare,
        b.BookedAt,
        RANK() OVER
          (PARTITION BY b.FlightID ORDER BY b.Fare DESC) AS FareRank,
        DENSE_RANK() OVER
          (PARTITION BY b.FlightID ORDER BY b.Fare DESC) AS DenseFareRank
    FROM dbo.Booking b
    JOIN dbo.Flight f ON f.FlightID=b.FlightID
    JOIN dbo.Passenger p ON p.PassengerID=b.PassengerID
    WHERE b.BookingStatus='CONFIRMED'
),
RevenueWithRunningTotal AS
(
    SELECT
        *,
        SUM(Fare) OVER
          (PARTITION BY FlightID
           ORDER BY BookedAt, BookingID
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningFlightRevenue
    FROM PassengerFareRanking
)
SELECT
    FlightNumber,
    PassengerName,
    Fare,
    FareRank,
    DenseFareRank,
    BookedAt,
    RunningFlightRevenue
FROM RevenueWithRunningTotal
ORDER BY FlightNumber, BookedAt, BookingID;
GO
