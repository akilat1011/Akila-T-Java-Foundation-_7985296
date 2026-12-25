USE AirlineDB;

-- Insert sample bookings for ranking
INSERT INTO Bookings
(passenger_id, flight_id, seat_number, fare)
VALUES
(3, 201, 'A3', 6000),
(4, 202, 'B1', 4000),
(5, 202, 'B2', 4000);

-- TASK 3: RANK AND DENSE_RANK

SELECT
    flight_id,
    passenger_id,
    fare,

    RANK() OVER (
        PARTITION BY flight_id
        ORDER BY fare DESC
    ) AS fare_rank,

    DENSE_RANK() OVER (
        PARTITION BY flight_id
        ORDER BY fare DESC
    ) AS dense_fare_rank

FROM Bookings;


-- TASK 4: CTE AND RUNNING REVENUE

WITH PassengerRanking AS
(
    SELECT
        booking_id,
        flight_id,
        passenger_id,
        fare,

        RANK() OVER (
            PARTITION BY flight_id
            ORDER BY fare DESC
        ) AS fare_rank,

        DENSE_RANK() OVER (
            PARTITION BY flight_id
            ORDER BY fare DESC
        ) AS dense_rank

    FROM Bookings
)

SELECT
    booking_id,
    flight_id,
    passenger_id,
    fare,
    fare_rank,
    dense_rank,

    SUM(fare) OVER (
        PARTITION BY flight_id
        ORDER BY booking_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_revenue

FROM PassengerRanking
ORDER BY flight_id, booking_id;


-- TASK 5: CORRELATED SUBQUERY
-- Passengers paying above their flight's average fare

SELECT
    p.passenger_id,
    p.passenger_name,
    b.flight_id,
    b.fare

FROM Passengers p

JOIN Bookings b
ON p.passenger_id = b.passenger_id

WHERE b.fare >
(
    SELECT AVG(b2.fare)
    FROM Bookings b2
    WHERE b2.flight_id = b.flight_id
);

-- Final booking report
SELECT * FROM Bookings;
