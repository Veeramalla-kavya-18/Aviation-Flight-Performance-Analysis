SELECT
    Year,
    COUNT(*) AS total_flights,
    MIN(FlightDate) AS first_date,
    MAX(FlightDate) AS last_date,
    SUM(Cancelled = 1) AS cancelled_flights,
    SUM(Diverted = 1) AS diverted_flights,
    SUM(FlightDate IS NULL) AS missing_dates,
    SUM(Origin IS NULL) AS missing_origins,
    SUM(DepDelay IS NULL) AS missing_departure_delays,
    SUM(ArrDelay IS NULL) AS missing_arrival_delays
FROM flights_staging
GROUP BY Year;