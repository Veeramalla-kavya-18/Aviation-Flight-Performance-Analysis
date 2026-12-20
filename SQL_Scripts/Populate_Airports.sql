INSERT IGNORE INTO Flight_Operations_Intelligence.airports
    (airport_id, airport_code, city_market_id, city_name, state_code, state_fips, state_name, wac)
SELECT OriginAirportID, MAX(Origin), MAX(OriginCityMarketID), MAX(OriginCityName),
       MAX(OriginState), MAX(OriginStateFips), MAX(OriginStateName), MAX(OriginWac)
FROM Flight_Operations_Intelligence.flights_staging
WHERE OriginAirportID IS NOT NULL
GROUP BY OriginAirportID;

INSERT IGNORE INTO Flight_Operations_Intelligence.airports
    (airport_id, airport_code, city_market_id, city_name, state_code, state_fips, state_name, wac)
SELECT DestAirportID, MAX(Dest), MAX(DestCityMarketID), MAX(DestCityName),
       MAX(DestState), MAX(DestStateFips), MAX(DestStateName), MAX(DestWac)
FROM Flight_Operations_Intelligence.flights_staging
WHERE DestAirportID IS NOT NULL
GROUP BY DestAirportID;
