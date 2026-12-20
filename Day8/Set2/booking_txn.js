const { MongoClient } = require("mongodb");

const uri = "mongodb://127.0.0.1:27017/?replicaSet=rs0";

const client = new MongoClient(uri);

async function bookSeat() {
    try {
        await client.connect();

        const db = client.db("AirlineBookingDB");

        const seats = db.collection("seats");
        const bookings = db.collection("bookings");

        const session = client.startSession();

        try {
            await session.withTransaction(async () => {

                const seat = await seats.findOne(
                    {
                        flight_id: 3,
                        seat_number: "C1",
                        seat_status: "Available"
                    },
                    { session }
                );

                if (!seat) {
                    throw new Error("Seat is not available");
                }

                const updateResult = await seats.updateOne(
                    {
                        _id: seat._id,
                        seat_status: "Available"
                    },
                    {
                        $set: {
                            seat_status: "Booked"
                        }
                    },
                    { session }
                );

                if (updateResult.modifiedCount !== 1) {
                    throw new Error("Seat booking failed");
                }

                await bookings.insertOne(
                    {
                        passenger_id: 8,
                        flight_id: 3,
                        seat_number: "C1",
                        fare: 4000,
                        booking_date: new Date(),
                        booking_status: "Confirmed"
                    },
                    { session }
                );

            });

            console.log("Seat booked successfully.");

        } catch (error) {
            console.log("Booking failed:", error.message);
            console.log("Transaction rolled back.");
        } finally {
            await session.endSession();
        }

    } catch (error) {
        console.log("Connection error:", error.message);
    } finally {
        await client.close();
    }
}

bookSeat();