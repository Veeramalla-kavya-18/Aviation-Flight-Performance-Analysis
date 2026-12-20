USE Flight_Operations_Intelligence;

CREATE OR REPLACE VIEW flights_clean AS
SELECT
    FlightDate,
    `Year`,
    Quarter,
    Month,
    DayofMonth,
    DayOfWeek,
    Airline,
    Operating_Airline,
    Origin,
    Dest,
    Cancelled,
    Diverted,
    DepDelayMinutes,
    ArrDelayMinutes,
    AirTime,
    Distance,
    CASE
        WHEN Cancelled = 1 THEN 'Cancelled'
        WHEN Diverted = 1 THEN 'Diverted'
        ELSE 'Completed'
    END AS FlightStatus,
    CASE
        WHEN DepDelayMinutes IS NULL THEN NULL
        WHEN DepDelayMinutes >= 15 THEN 1
        ELSE 0
    END AS DepDelay15Flag,
    CASE
        WHEN ArrDelayMinutes IS NULL THEN NULL
        WHEN ArrDelayMinutes >= 15 THEN 1
        ELSE 0
    END AS ArrDelay15Flag
FROM flights_staging;