USE Flight_Operations_Intelligence;

SELECT
    Airline,
    COUNT(*) AS total_flights
FROM flights_clean
WHERE `Year` = 2022
GROUP BY Airline
ORDER BY total_flights DESC
LIMIT 10;