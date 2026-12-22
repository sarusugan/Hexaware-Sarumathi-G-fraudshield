/*
Day 8 Set 2 - Task 5
MongoDB 8.0 airline seat booking transaction.
Run with mongosh connected to a replica set or sharded cluster.
The seat document is conditionally updated and the booking document inserted
inside the same transaction.
*/
const airlineDb = db.getSiblingDB("AirlineSeatBookingLab");
const seats = airlineDb.seats;
const bookings = airlineDb.bookings;
const passengers = airlineDb.passengers;

seats.createIndex({ flightId: 1, seatNumber: 1 }, { unique: true });
bookings.createIndex({ flightId: 1, seatNumber: 1 }, { unique: true });

passengers.updateOne(
  { passengerId: 5 },
  { $setOnInsert: { passengerId: 5, name: "Kabir Das", email: "kabir@example.test" } },
  { upsert: true }
);

seats.updateOne(
  { flightId: 501, seatNumber: "1A" },
  { $setOnInsert: { flightId: 501, seatNumber: "1A", status: "AVAILABLE" } },
  { upsert: true }
);

const flightId = 501;
const seatNumber = "1A";
const passengerId = 5;
const fare = NumberDecimal("6100.00");
const bookingRef = UUID();

const session = db.getMongo().startSession();
const sessionDb = session.getDatabase("AirlineSeatBookingLab");
const sessionSeats = sessionDb.seats;
const sessionBookings = sessionDb.bookings;
const sessionPassengers = sessionDb.passengers;

try {
  session.withTransaction(() => {
    const passenger = sessionPassengers.findOne({ passengerId });
    if (!passenger) {
      throw new Error("Passenger does not exist.");
    }

    // Atomic conditional claim: only one transaction can change AVAILABLE to BOOKED.
    const seatClaim = sessionSeats.updateOne(
      { flightId, seatNumber, status: "AVAILABLE" },
      { $set: { status: "BOOKED", bookedAt: new Date() } }
    );

    if (seatClaim.modifiedCount !== 1) {
      throw new Error("Seat is not available; another customer may have booked it.");
    }

    sessionBookings.insertOne({
      bookingRef,
      flightId,
      seatNumber,
      passengerId,
      passengerName: passenger.name,
      fare,
      status: "CONFIRMED",
      bookedAt: new Date()
    });
  }, {
    readConcern: { level: "snapshot" },
    writeConcern: { w: "majority" },
    readPreference: "primary"
  });

  print("Booking committed. Booking reference: " + bookingRef);
} catch (error) {
  print("Booking aborted; seat update and booking insert were rolled back: " + error.message);
} finally {
  session.endSession();
}

print("\nSeat status:");
seats.find({ flightId, seatNumber }).forEach(printjson);

print("\nBooking record:");
bookings.find({ bookingRef }).forEach(printjson);

/*
Concurrency note:
Two clients can both initially read a seat as AVAILABLE, but the conditional
update is the atomic claim. If one transaction commits first, the competing
transaction cannot successfully update that same seat document. The unique
index on (flightId, seatNumber) in bookings is an additional duplicate guard.

MongoDB multi-document transactions require a replica set or sharded cluster.
Transactions add coordination, conflict detection, replication/commit overhead
and latency compared with a single-document atomic write.
*/
