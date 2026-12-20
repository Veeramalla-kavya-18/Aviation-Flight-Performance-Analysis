INSERT IGNORE INTO Flight_Operations_Intelligence.marketing_airlines
    (DOT_ID_Marketing_Airline, Marketing_Airline_Network, IATA_Code_Marketing_Airline)
SELECT
    DOT_ID_Marketing_Airline,
    MAX(Marketing_Airline_Network),
    MAX(IATA_Code_Marketing_Airline)
FROM Flight_Operations_Intelligence.flights_staging
WHERE DOT_ID_Marketing_Airline IS NOT NULL
GROUP BY DOT_ID_Marketing_Airline;