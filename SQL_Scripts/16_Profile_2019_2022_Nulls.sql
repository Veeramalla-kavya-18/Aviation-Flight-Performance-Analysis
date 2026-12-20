USE Flight_Operations_Intelligence;

SELECT
    `Year`,
    COUNT(*) AS total_rows,
    SUM(FlightDate IS NULL) AS missing_dates,
    SUM(Airline IS NULL) AS missing_airlines,
    SUM(Origin IS NULL) AS missing_origins,
    SUM(Dest IS NULL) AS missing_destinations,
    SUM(Cancelled IS NULL) AS missing_cancelled_flags,
    SUM(Diverted IS NULL) AS missing_diverted_flags,
    SUM(DepDelayMinutes IS NULL) AS missing_departure_delays,
    SUM(ArrDelayMinutes IS NULL) AS missing_arrival_delays,
    SUM(DivAirportLandings IS NULL) AS missing_diverted_landings
FROM flights_staging
WHERE `Year` BETWEEN 2019 AND 2022
GROUP BY `Year`
ORDER BY `Year`;