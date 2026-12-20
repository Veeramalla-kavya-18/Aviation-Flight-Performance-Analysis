INSERT IGNORE INTO Flight_Operations_Intelligence.flight_dates
    (FlightDate, `Year`, Quarter, Month, DayofMonth, DayOfWeek)
SELECT
SELECT
    FlightDate, MAX(`Year`), MAX(Quarter), MAX(Month),
    MAX(DayofMonth), MAX(DayOfWeek)
FROM Flight_Operations_Intelligence.flights_staging
WHERE FlightDate IS NOT NULL
GROUP BY FlightDate;