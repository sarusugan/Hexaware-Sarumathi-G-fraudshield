CREATE DATABASE AirlineBookingDB;
USE AirlineBookingDB;

CREATE TABLE Flights (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(20),
    source_city VARCHAR(50),
    destination_city VARCHAR(50),
    flight_date DATE
);

CREATE TABLE Passengers (
    passenger_id INT PRIMARY KEY,
    passenger_name VARCHAR(100)
);

CREATE TABLE Seats (
    seat_id INT PRIMARY KEY,
    flight_id INT,
    seat_number VARCHAR(10),
    seat_status VARCHAR(20) DEFAULT 'Available',
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id),
    UNIQUE (flight_id, seat_number)
);

CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    passenger_id INT,
    flight_id INT,
    seat_id INT,
    fare DECIMAL(10,2),
    booking_date DATETIME,
    booking_status VARCHAR(20),
    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id),
    UNIQUE (seat_id)
);