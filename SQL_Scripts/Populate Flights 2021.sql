INSERT INTO Flight_Operations_Intelligence.flights (
    flight_date, marketing_airline_id, operating_airline_id,
    origin_airport_id, destination_airport_id,
    marketing_flight_number, operating_flight_number,
    codeshare_partners, tail_number,
    origin_airport_seq_id, destination_airport_seq_id,
    cancelled, diverted, crs_dep_time, dep_time,
    dep_delay_minutes, dep_delay, arr_time, arr_delay_minutes,
    air_time, crs_elapsed_time, actual_elapsed_time, distance,
    dep_del15, departure_delay_groups, dep_time_block,
    taxi_out, wheels_off, wheels_on, taxi_in, crs_arr_time,
    arr_delay, arr_del15, arrival_delay_groups, arr_time_block,
    distance_group, div_airport_landings
)
SELECT
    s.FlightDate, ma.marketing_airline_id, oa.operating_airline_id,
    s.OriginAirportID, s.DestAirportID,
    s.Flight_Number_Marketing_Airline,
    s.Flight_Number_Operating_Airline,
    s.Operated_or_Branded_Code_Share_Partners, s.Tail_Number,
    s.OriginAirportSeqID, s.DestAirportSeqID,
    s.Cancelled, s.Diverted, s.CRSDepTime, s.DepTime,
    s.DepDelayMinutes, s.DepDelay, s.ArrTime, s.ArrDelayMinutes,
    s.AirTime, s.CRSElapsedTime, s.ActualElapsedTime, s.Distance,
    s.DepDel15, s.DepartureDelayGroups, s.DepTimeBlk,
    s.TaxiOut, s.WheelsOff, s.WheelsOn, s.TaxiIn, s.CRSArrTime,
    s.ArrDelay, s.ArrDel15, s.ArrivalDelayGroups, s.ArrTimeBlk,
    s.DistanceGroup, s.DivAirportLandings
FROM Flight_Operations_Intelligence.flights_staging AS s
JOIN Flight_Operations_Intelligence.marketing_airlines AS ma
  ON ma.DOT_ID_Marketing_Airline = s.DOT_ID_Marketing_Airline
JOIN Flight_Operations_Intelligence.operating_airlines AS oa
  ON oa.DOT_ID_Operating_Airline = s.DOT_ID_Operating_Airline
JOIN Flight_Operations_Intelligence.airports AS origin
  ON origin.airport_id = s.OriginAirportID
JOIN Flight_Operations_Intelligence.airports AS destination
  ON destination.airport_id = s.DestAirportID
JOIN Flight_Operations_Intelligence.flight_dates AS fd
  ON fd.FlightDate = s.FlightDate
WHERE s.`Year` = 2021;