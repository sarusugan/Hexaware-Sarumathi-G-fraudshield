DAY 8 - SET 2: AIRLINE SEAT BOOKING
Complete runnable practice package
SQL Server 2025 + MongoDB 8.0

ASSIGNMENT DELIVERABLES
1. booking_transaction.sql
   - checks seat availability
   - inserts booking and updates seat in one transaction with error handling
   - contains two-session READ COMMITTED and SERIALIZABLE concurrency scripts
2. ranking_report.sql
   - RANK and DENSE_RANK per flight
   - CTE rewrite with SUM() OVER running revenue
3. booking_txn.js
   - MongoDB session transaction updates seat document and inserts booking
4. booking_concurrency_note.txt
   - short explanation of observed behaviour

SUPPORTING FILE
00_setup.sql creates AirlineSeatBookingLab, sample flight, passengers, seats
and sample bookings. All sample data is practice data created for this exercise.

SQL SERVER 2025 - SSMS 22
1. Connect to your SQL Server 2025 instance.
2. Run all of 00_setup.sql (F5).
3. Run all of booking_transaction.sql (F5). The normal booking attempt uses
   seat 1A. If it was already booked from an earlier run, the script will
   correctly report that the seat is unavailable.
4. To repeat Task 1, use the optional reset statements at the bottom of
   booking_transaction.sql after checking there are no concurrent sessions.
5. For Task 2, add the dedicated 9Z seat (the script does this), then open TWO
   SSMS query windows.
   - Copy the Session A READ COMMITTED block into window A and execute it.
   - While A is in its 15-second WAITFOR delay, execute the Session B block
     in window B.
   - Expected: A commits; B waits, then fails because the seat is BOOKED.
   - Reset 9Z using the reset statements in the script.
   - Repeat with SERIALIZABLE. For that test, remove UPDLOCK,HOLDLOCK from the
     Session B lookup as explained in the SQL comments; set both sessions to
     SERIALIZABLE. Expected: A commits; B waits and then fails.
6. Run ranking_report.sql. You should see the fare ranks and running revenue.
7. Read booking_concurrency_note.txt.

MONGODB 8.0 - MONGOSH
1. Connect to a replica set or sharded cluster. Example:
   mongosh "mongodb://localhost:27017/?replicaSet=rs0"
2. Run the script:
   load("C:/path/to/Day8_Set2_Airline_Seat_Booking/booking_txn.js")
   Replace the path with the actual folder path.
3. Check the displayed seat and booking document.
4. If the transaction-not-supported error appears, MongoDB is running as a
   standalone server. Use a replica set or sharded cluster.

NOTES
- Flight 501 is HX501 (Chennai to Bengaluru).
- Seat 1A is initially AVAILABLE. Other seats have sample bookings for the
  fare-ranking exercise.
- Seat 9Z is added for concurrency testing.
- Re-running setup does not reset existing data.
- The unique constraints/indexes are deliberate safeguards against duplicate
  bookings. SQL Server and MongoDB scripts use their respective native syntax.
