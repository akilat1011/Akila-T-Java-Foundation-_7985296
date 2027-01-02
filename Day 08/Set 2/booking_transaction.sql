CREATE DATABASE IF NOT EXISTS AirlineDB;
USE AirlineDB;

DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS FlightSeats;
DROP TABLE IF EXISTS Passengers;
DROP TABLE IF EXISTS Flights;

-- Create Flights table
CREATE TABLE Flights (
    flight_id INT PRIMARY KEY,
    flight_name VARCHAR(50)
) ENGINE=InnoDB;

-- Create Passengers table
CREATE TABLE Passengers (
    passenger_id INT PRIMARY KEY,
    passenger_name VARCHAR(50)
) ENGINE=InnoDB;

-- Create FlightSeats table
CREATE TABLE FlightSeats (
    flight_id INT,
    seat_number VARCHAR(10),
    seat_status VARCHAR(20) DEFAULT 'AVAILABLE',
    PRIMARY KEY (flight_id, seat_number),
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id)
) ENGINE=InnoDB;

-- Create Bookings table
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    passenger_id INT,
    flight_id INT,
    seat_number VARCHAR(10),
    fare DECIMAL(10,2),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (flight_id, seat_number),
    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    FOREIGN KEY (flight_id, seat_number)
        REFERENCES FlightSeats(flight_id, seat_number)
) ENGINE=InnoDB;

-- Insert sample data
INSERT INTO Flights VALUES
(201, 'Air India'),
(202, 'Indigo');

INSERT INTO Passengers VALUES
(1, 'Arun'),
(2, 'Priya'),
(3, 'Kumar'),
(4, 'Divya'),
(5, 'Rahul');

INSERT INTO FlightSeats VALUES
(201, 'A1', 'AVAILABLE'),
(201, 'A2', 'AVAILABLE'),
(201, 'A3', 'AVAILABLE'),
(202, 'B1', 'AVAILABLE'),
(202, 'B2', 'AVAILABLE');

-- TASK 1: BOOKING TRANSACTION

START TRANSACTION;

-- Lock the selected seat
SELECT seat_status
FROM FlightSeats
WHERE flight_id = 201
AND seat_number = 'A1'
FOR UPDATE;

-- Check availability before booking
UPDATE FlightSeats
SET seat_status = 'BOOKED'
WHERE flight_id = 201
AND seat_number = 'A1'
AND seat_status = 'AVAILABLE';

-- Insert booking only if seat is available
INSERT INTO Bookings
(passenger_id, flight_id, seat_number, fare)
SELECT 1, 201, 'A1', 5000
WHERE ROW_COUNT() = 1;

COMMIT;

-- Verify booking
SELECT * FROM FlightSeats;
SELECT * FROM Bookings;


-- TASK 2: TWO SESSION LOCKING EXPERIMENT
-- First reset seat A2 for the experiment.

UPDATE FlightSeats
SET seat_status = 'AVAILABLE'
WHERE flight_id = 201 AND seat_number = 'A2';

-- SESSION A:
-- START TRANSACTION;
-- SELECT seat_status FROM FlightSeats
-- WHERE flight_id = 201 AND seat_number = 'A2'
-- FOR UPDATE;
--
-- Keep Session A open.

-- SESSION B:
-- START TRANSACTION;
-- SELECT seat_status FROM FlightSeats
-- WHERE flight_id = 201 AND seat_number = 'A2'
-- FOR UPDATE;
--
-- Session B waits for Session A.

-- SESSION A: Execute these statements.
-- UPDATE FlightSeats SET seat_status = 'BOOKED'
-- WHERE flight_id = 201 AND seat_number = 'A2';
--
-- INSERT INTO Bookings
-- (passenger_id, flight_id, seat_number, fare)
-- VALUES (2, 201, 'A2', 5500);
--
-- COMMIT;

-- SESSION B:
-- After waiting, check seat status again.
-- It should show BOOKED.
-- ROLLBACK;

-- Final verification
SELECT * FROM FlightSeats;
SELECT * FROM Bookings;
