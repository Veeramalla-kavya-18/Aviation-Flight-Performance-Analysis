-- Project: Aviation Flight Performance Analysis Using MySQL (2018–2022)

-- Business Problem:
-- Airlines need to understand how reliably their flights operate across
-- airlines, airports, routes, and time periods. This project analyzes flight
-- delays, cancellations, diversions, and on-time performance using MySQL.

-- Problem Statement:
-- Analyze 2018–2022 flight records to compare flight volume and operating
-- performance across years, airlines, airports, routes, and scheduled times.

-- Objectives:
-- 1. Measure flight volume by year and month.
-- 2. Compare airline delay and on-time-arrival performance.
-- 3. Analyze cancellations and diversions.
-- 4. Identify airports, routes, and time periods with higher delays.
-- 5. Apply SQL aggregates, subqueries, views, CTEs, and stored procedures.

-- 1.How many flight records are in the imported data for each year, 2018–2022?
USE Flight_Operations_Intelligence;
SELECT
    'Year',
    COUNT(*) AS total_flight_records
FROM flights_staging
GROUP BY 'Year'
ORDER BY 'Year';

-- II. Derived table
SELECT
    yearly_counts.`Year`,
    yearly_counts.total_flight_records
FROM (
    SELECT
        `Year`,
        COUNT(*) AS total_flight_records
    FROM flights_staging
    GROUP BY `Year`
) AS yearly_counts
ORDER BY yearly_counts.`Year`;

-- III. CTE
WITH yearly_counts AS (
    SELECT
        `Year`,
        COUNT(*) AS total_flight_records
    FROM flights_staging
    GROUP BY `Year`
)
SELECT
    `Year`,
    total_flight_records
FROM yearly_counts
ORDER BY `Year`;

-- IV. Stored procedure
USE Flight_Operations_Intelligence;

DROP PROCEDURE IF EXISTS q01_annual_flight_records;

DELIMITER //

CREATE PROCEDURE q01_annual_flight_records()
BEGIN
    SELECT
        `Year`,
        COUNT(*) AS total_flight_records
    FROM flights_staging
    GROUP BY `Year`
    ORDER BY `Year`;
END//

DELIMITER ;

CALL q01_annual_flight_records();


-- Q2. Which airlines have the most flight records across the full 2018–2022 period?
-- I. Direct aggregation
USE Flight_Operations_Intelligence;

SELECT
    Airline,
    COUNT(*) AS total_flight_records
FROM flights_clean
GROUP BY Airline
ORDER BY total_flight_records DESC
LIMIT 10;

-- II. Derived table
SELECT
    airline_counts.Airline,
    airline_counts.total_flight_records
FROM (
    SELECT
        Airline,
        COUNT(*) AS total_flight_records
    FROM flights_clean
    GROUP BY Airline
) AS airline_counts
ORDER BY airline_counts.total_flight_records DESC
LIMIT 10;

-- III. CTE
WITH airline_counts AS (
    SELECT
        Airline,
        COUNT(*) AS total_flight_records
    FROM flights_clean
    GROUP BY Airline
)
SELECT
    Airline,
    total_flight_records
FROM airline_counts
ORDER BY total_flight_records DESC
LIMIT 10;

-- IV. Stored procedure
DELIMITER //

DROP PROCEDURE IF EXISTS q02_top_airlines_2018_2022//

CREATE PROCEDURE q02_top_airlines_2018_2022()
BEGIN
    SELECT
        Airline,
        COUNT(*) AS total_flight_records
    FROM flights_clean
    GROUP BY Airline
    ORDER BY total_flight_records DESC
    LIMIT 10;
END//

DELIMITER ;

CALL q02_top_airlines_2018_2022();

-- Q4. Which airlines have the highest percentage of flights arriving 15 or more minutes late?
USE Flight_Operations_Intelligence;

SELECT
    Airline,
    COUNT(*) AS flights_with_arrival_data,
    SUM(ArrDelay15Flag = 1) AS flights_15_minutes_late_or_more,
    ROUND(
        100.0 * SUM(ArrDelay15Flag = 1) / COUNT(ArrDelay15Flag),
        2
    ) AS late_flight_percentage
FROM flights_clean
WHERE ArrDelay15Flag IS NOT NULL
GROUP BY Airline
ORDER BY late_flight_percentage DESC
LIMIT 10;
select * from flights_clean;

-- Q5. Which airlines have the most cancelled flights from 2018–2022?
USE Flight_Operations_Intelligence;

SELECT
    Airline,
    COUNT(*) AS cancelled_flights
FROM flights_clean
WHERE Cancelled = 1
GROUP BY Airline
ORDER BY cancelled_flights DESC
LIMIT 10;

-- Q6. Which 10 airport pairs had the most flights from 2018–2022?
USE Flight_Operations_Intelligence;

WITH route_counts AS (
    SELECT
        Origin,
        Dest,
        COUNT(*) AS total_flights
    FROM flights_staging
    GROUP BY Origin, Dest
)
SELECT
    Origin,
    Dest,
    total_flights
FROM route_counts
ORDER BY total_flights DESC
LIMIT 10;

-- Q7. Which 10 airlines had the highest cancellation rate from 2018–2022?

USE Flight_Operations_Intelligence;

SELECT
    Airline,
    COUNT(*) AS total_flights,
    SUM(Cancelled = 1) AS cancelled_flights,
    ROUND(100.0 * SUM(Cancelled = 1) / COUNT(*), 2) AS cancellation_rate_pct
FROM flights_staging
GROUP BY Airline
HAVING COUNT(*) >= 1000
ORDER BY cancellation_rate_pct DESC
LIMIT 10;

-- Q8. Which 10 airlines had the highest average arrival delay from 2018–2022?
-- I. Direct aggregation
USE Flight_Operations_Intelligence;

SELECT
    Airline,
    ROUND(AVG(ArrDelayMinutes), 2) AS avg_arrival_delay_minutes,
    COUNT(ArrDelayMinutes) AS flights_with_delay_data
FROM flights_staging
GROUP BY Airline
HAVING COUNT(ArrDelayMinutes) >= 1000
ORDER BY avg_arrival_delay_minutes DESC
LIMIT 10;
-- II. Derived table
USE Flight_Operations_Intelligence;

SELECT
    airline_delays.Airline,
    airline_delays.avg_arrival_delay_minutes,
    airline_delays.flights_with_delay_data
FROM (
    SELECT
        Airline,
        ROUND(AVG(ArrDelayMinutes), 2) AS avg_arrival_delay_minutes,
        COUNT(ArrDelayMinutes) AS flights_with_delay_data
    FROM flights_staging
    GROUP BY Airline
    HAVING COUNT(ArrDelayMinutes) >= 1000
) AS airline_delays
ORDER BY airline_delays.avg_arrival_delay_minutes DESC
LIMIT 10;
-- III. CTE
USE Flight_Operations_Intelligence;

WITH airline_delays AS (
    SELECT
        Airline,
        ROUND(AVG(ArrDelayMinutes), 2) AS avg_arrival_delay_minutes,
        COUNT(ArrDelayMinutes) AS flights_with_delay_data
    FROM flights_staging
    GROUP BY Airline
    HAVING COUNT(ArrDelayMinutes) >= 1000
)
SELECT
    Airline,
    avg_arrival_delay_minutes,
    flights_with_delay_data
FROM airline_delays
ORDER BY avg_arrival_delay_minutes DESC
LIMIT 10;
-- IV. Stored procedure
USE Flight_Operations_Intelligence;

DROP PROCEDURE IF EXISTS q08_top_airlines_avg_arrival_delay;

DELIMITER //

CREATE PROCEDURE q08_top_airlines_avg_arrival_delay()
BEGIN
    SELECT
        Airline,
        ROUND(AVG(ArrDelayMinutes), 2) AS avg_arrival_delay_minutes,
        COUNT(ArrDelayMinutes) AS flights_with_delay_data
    FROM flights_staging
    GROUP BY Airline
    HAVING COUNT(ArrDelayMinutes) >= 1000
    ORDER BY avg_arrival_delay_minutes DESC
    LIMIT 10;
END//

DELIMITER ;

CALL q08_top_airlines_avg_arrival_delay();

-- Q9. How did flight cancellation rates change each year from 2018–2022, and which year had the highest rate?
-- I. Aggregation with a window function
USE Flight_Operations_Intelligence;

SELECT
    `Year`,
    total_flights,
    cancelled_flights,
    cancellation_rate_pct,
    RANK() OVER (ORDER BY cancellation_rate_pct DESC) AS cancellation_rate_rank
FROM (
    SELECT
        `Year`,
        COUNT(*) AS total_flights,
        SUM(Cancelled = 1) AS cancelled_flights,
        ROUND(100.0 * SUM(Cancelled = 1) / COUNT(*), 2) AS cancellation_rate_pct
    FROM flights_staging
    WHERE `Year` BETWEEN 2018 AND 2022
    GROUP BY `Year`
) AS yearly_cancellations
ORDER BY `Year`;

-- II. CTE with a window function

USE Flight_Operations_Intelligence;

WITH yearly_cancellations AS (
    SELECT
        `Year`,
        COUNT(*) AS total_flights,
        SUM(Cancelled = 1) AS cancelled_flights,
        ROUND(100.0 * SUM(Cancelled = 1) / COUNT(*), 2) AS cancellation_rate_pct
    FROM flights_staging
    WHERE `Year` BETWEEN 2018 AND 2022
    GROUP BY `Year`
)
SELECT
    `Year`,
    total_flights,
    cancelled_flights,
    cancellation_rate_pct,
    RANK() OVER (ORDER BY cancellation_rate_pct DESC) AS cancellation_rate_rank
FROM yearly_cancellations
ORDER BY `Year`;

-- III. View for a reusable annual report

USE Flight_Operations_Intelligence;

CREATE OR REPLACE VIEW yearly_cancellation_rates AS
SELECT
    `Year`,
    COUNT(*) AS total_flights,
    SUM(Cancelled = 1) AS cancelled_flights,
    ROUND(100.0 * SUM(Cancelled = 1) / COUNT(*), 2) AS cancellation_rate_pct
FROM flights_staging
WHERE `Year` BETWEEN 2018 AND 2022
GROUP BY `Year`;

-- IV. Stored procedure

SELECT
    `Year`,
    total_flights,
    cancelled_flights,
    cancellation_rate_pct,
    RANK() OVER (ORDER BY cancellation_rate_pct DESC) AS cancellation_rate_rank
FROM yearly_cancellation_rates
ORDER BY `Year`;

USE Flight_Operations_Intelligence;

DROP PROCEDURE IF EXISTS q09_yearly_cancellation_rates;

DELIMITER //

CREATE PROCEDURE q09_yearly_cancellation_rates()
BEGIN
    WITH yearly_cancellations AS (
        SELECT
            `Year`,
            COUNT(*) AS total_flights,
            SUM(Cancelled = 1) AS cancelled_flights,
            ROUND(100.0 * SUM(Cancelled = 1) / COUNT(*), 2) AS cancellation_rate_pct
        FROM flights_staging
        WHERE `Year` BETWEEN 2018 AND 2022
        GROUP BY `Year`
    )
    SELECT
        `Year`,
        total_flights,
        cancelled_flights,
        cancellation_rate_pct,
        RANK() OVER (ORDER BY cancellation_rate_pct DESC) AS cancellation_rate_rank
    FROM yearly_cancellations
    ORDER BY `Year`;
END//

DELIMITER ;

CALL q09_yearly_cancellation_rates();

-- Q10. Which origin airports had the most flights cancelled from 2018–2022?
-- I. Direct aggregation

USE Flight_Operations_Intelligence;

SELECT
    Origin AS origin_airport,
    COUNT(*) AS total_flights,
    SUM(Cancelled = 1) AS cancelled_flights,
    ROUND(100.0 * SUM(Cancelled = 1) / COUNT(*), 2) AS cancellation_rate_pct
FROM flights_staging
WHERE `Year` BETWEEN 2018 AND 2022
GROUP BY Origin
HAVING COUNT(*) >= 10000
ORDER BY cancelled_flights DESC
LIMIT 10;

-- II. CTE

USE Flight_Operations_Intelligence;

WITH airport_cancellations AS (
    SELECT
        Origin AS origin_airport,
        COUNT(*) AS total_flights,
        SUM(Cancelled = 1) AS cancelled_flights,
        ROUND(100.0 * SUM(Cancelled = 1) / COUNT(*), 2) AS cancellation_rate_pct
    FROM flights_staging
    WHERE `Year` BETWEEN 2018 AND 2022
    GROUP BY Origin
    HAVING COUNT(*) >= 10000
)
SELECT
    origin_airport,
    total_flights,
    cancelled_flights,
    cancellation_rate_pct
FROM airport_cancellations
ORDER BY cancelled_flights DESC
LIMIT 10;

-- Q11. Which flight routes had the highest rate of arrivals delayed by 15 minutes or more from 2018–2022?
-- CTE and a window function
USE Flight_Operations_Intelligence;
WITH route_delay_rates AS (
    SELECT
        Origin,
        Dest,
        COUNT(ArrDelay15Flag) AS flights_with_arrival_data,
        SUM(ArrDelay15Flag = 1) AS flights_delayed_15_minutes_or_more,
        ROUND(
            100.0 * SUM(ArrDelay15Flag = 1) / COUNT(ArrDelay15Flag),2
        ) AS late_arrival_rate_pct
    FROM flights_clean
    GROUP BY Origin, Dest
    HAVING COUNT(ArrDelay15Flag) >= 5000
),
ranked_routes AS (
    SELECT
        Origin,
        Dest,
        flights_with_arrival_data,
        flights_delayed_15_minutes_or_more,
        late_arrival_rate_pct,
        RANK() OVER (ORDER BY late_arrival_rate_pct DESC) AS route_rank
    FROM route_delay_rates
)
SELECT
    Origin,
    Dest,
    flights_with_arrival_data,
    flights_delayed_15_minutes_or_more,
    late_arrival_rate_pct,
    route_rank
FROM ranked_routes
WHERE route_rank <= 10
ORDER BY route_rank, Origin, Dest;

-- Q12. Which months had the highest number of flights delayed by 15 minutes or more on arrival?
-- derived table
USE Flight_Operations_Intelligence;

SELECT
    monthly_delays.Month,
    monthly_delays.flights_with_arrival_data,
    monthly_delays.late_arrivals_15_minutes_or_more,
    monthly_delays.late_arrival_rate_pct
FROM (
    SELECT
        Month,
        COUNT(ArrDelay15Flag) AS flights_with_arrival_data,
        SUM(ArrDelay15Flag = 1) AS late_arrivals_15_minutes_or_more,
        ROUND(
            100.0 * SUM(ArrDelay15Flag = 1) / COUNT(ArrDelay15Flag),
            2
        ) AS late_arrival_rate_pct
    FROM flights_clean
    GROUP BY Month
) AS monthly_delays
ORDER BY monthly_delays.late_arrivals_15_minutes_or_more DESC;

-- Q13. Which airlines had the most diversions from 2018–2022?
-- subquery
USE Flight_Operations_Intelligence;

SELECT 
    airline_diversions.Airline,
    airline_diversions.total_flights,
    airline_diversions.diverted_flights,
    airline_diversions.diversion_rate_pct
FROM
    (SELECT 
        Airline,
            COUNT(*) AS total_flights,
            SUM(Diverted = 1) AS diverted_flights,
            ROUND(100.0 * SUM(Diverted = 1) / COUNT(*), 3) AS diversion_rate_pct
    FROM
        flights_staging
    GROUP BY Airline
    HAVING COUNT(*) >= 1000) AS airline_diversions
ORDER BY airline_diversions.diverted_flights DESC
LIMIT 10;

-- Q14. Which quarter each year had the highest rate of flights departing 15 or more minutes late?
-- I. Derived table with a window function
USE Flight_Operations_Intelligence;

SELECT
    ranked_quarters.`Year`,
    ranked_quarters.Quarter,
    ranked_quarters.flights_with_departure_data,
    ranked_quarters.late_departures,
    ranked_quarters.late_departure_rate_pct
FROM (
    SELECT
        quarterly_rates.*,
        RANK() OVER (
            PARTITION BY quarterly_rates.`Year`
            ORDER BY quarterly_rates.late_departure_rate_pct DESC
        ) AS quarter_rank
    FROM (
        SELECT
            `Year`,
            Quarter,
            COUNT(DepDelay15Flag) AS flights_with_departure_data,
            SUM(DepDelay15Flag = 1) AS late_departures,
            ROUND(
                100.0 * SUM(DepDelay15Flag = 1) / COUNT(DepDelay15Flag),
                2
            ) AS late_departure_rate_pct
        FROM flights_clean
        GROUP BY `Year`, Quarter
        HAVING COUNT(DepDelay15Flag) >= 1000
    ) AS quarterly_rates
) AS ranked_quarters
WHERE ranked_quarters.quarter_rank = 1
ORDER BY ranked_quarters.`Year`;

-- II. CTE with a window function
USE Flight_Operations_Intelligence;

WITH quarterly_rates AS (
    SELECT
        `Year`,
        Quarter,
        COUNT(DepDelay15Flag) AS flights_with_departure_data,
        SUM(DepDelay15Flag = 1) AS late_departures,
        ROUND(
            100.0 * SUM(DepDelay15Flag = 1) / COUNT(DepDelay15Flag),
            2
        ) AS late_departure_rate_pct
    FROM flights_clean
    GROUP BY `Year`, Quarter
    HAVING COUNT(DepDelay15Flag) >= 1000
),
ranked_quarters AS (
    SELECT
        `Year`,
        Quarter,
        flights_with_departure_data,
        late_departures,
        late_departure_rate_pct,
        RANK() OVER (
            PARTITION BY `Year`
            ORDER BY late_departure_rate_pct DESC
        ) AS quarter_rank
    FROM quarterly_rates
)
SELECT
    `Year`,
    Quarter,
    flights_with_departure_data,
    late_departures,
    late_departure_rate_pct
FROM ranked_quarters
WHERE quarter_rank = 1
ORDER BY `Year`;

-- III. Stored procedure
USE Flight_Operations_Intelligence;

DROP PROCEDURE IF EXISTS q14_top_departure_delay_quarter;

DELIMITER //

CREATE PROCEDURE q14_top_departure_delay_quarter()
BEGIN
    WITH quarterly_rates AS (
        SELECT
            `Year`,
            Quarter,
            COUNT(DepDelay15Flag) AS flights_with_departure_data,
            SUM(DepDelay15Flag = 1) AS late_departures,
            ROUND(
                100.0 * SUM(DepDelay15Flag = 1) / COUNT(DepDelay15Flag),
                2
            ) AS late_departure_rate_pct
        FROM flights_clean
        GROUP BY `Year`, Quarter
        HAVING COUNT(DepDelay15Flag) >= 1000
    ),
    ranked_quarters AS (
        SELECT
            `Year`,
            Quarter,
            flights_with_departure_data,
            late_departures,
            late_departure_rate_pct,
            RANK() OVER (
                PARTITION BY `Year`
                ORDER BY late_departure_rate_pct DESC
            ) AS quarter_rank
        FROM quarterly_rates
    )
    SELECT
        `Year`,
        Quarter,
        flights_with_departure_data,
        late_departures,
        late_departure_rate_pct
    FROM ranked_quarters
    WHERE quarter_rank = 1
    ORDER BY `Year`;
END//

DELIMITER ;

CALL q14_top_departure_delay_quarter();

-- Q15. Which day of the week had the best arrival on-time rate across 2018–2022?

USE Flight_Operations_Intelligence;

SELECT
    CASE DayOfWeek
        WHEN 1 THEN 'Sunday'
        WHEN 2 THEN 'Monday'
        WHEN 3 THEN 'Tuesday'
        WHEN 4 THEN 'Wednesday'
        WHEN 5 THEN 'Thursday'
        WHEN 6 THEN 'Friday'
        WHEN 7 THEN 'Saturday'
        ELSE 'Unknown'
    END AS day_of_week,
    COUNT(*) AS completed_flights_with_arrival_data,
    SUM(ArrDelay15Flag = 0) AS flights_arriving_less_than_15_minutes_late,
    ROUND(
        100.0 * SUM(ArrDelay15Flag = 0) / COUNT(*),
        2
    ) AS on_time_arrival_rate_pct
FROM flights_clean
WHERE Cancelled = 0
  AND Diverted = 0
  AND ArrDelay15Flag IS NOT NULL
GROUP BY DayOfWeek
ORDER BY on_time_arrival_rate_pct DESC;

-- Q16. Which 10 routes had the most flights cancelled from 2018–2022?
USE Flight_Operations_Intelligence;

SELECT
    Origin,
    Dest,
    COUNT(*) AS total_flights,
    SUM(Cancelled = 1) AS cancelled_flights,
    ROUND(
        100.0 * SUM(Cancelled = 1) / COUNT(*),
        2
    ) AS cancellation_rate_pct
FROM flights_staging
GROUP BY Origin, Dest
HAVING COUNT(*) >= 1000
ORDER BY cancelled_flights DESC
LIMIT 10;

-- Q17. Which five origin airports handled the most completed flights in each year, 2018–2022?
-- I. CTE with a window function

USE Flight_Operations_Intelligence;

WITH airport_year_counts AS (
    SELECT
        `Year`,
        Origin,
        COUNT(*) AS completed_flights
    FROM flights_staging
    WHERE Cancelled = 0
    GROUP BY `Year`, Origin
),
ranked_airports AS (
    SELECT
        `Year`,
        Origin,
        completed_flights,
        ROW_NUMBER() OVER (
            PARTITION BY `Year`
            ORDER BY completed_flights DESC, Origin
        ) AS airport_rank
    FROM airport_year_counts
)
SELECT
    `Year`,
    Origin,
    completed_flights,
    airport_rank
FROM ranked_airports
WHERE airport_rank <= 5
ORDER BY `Year`, airport_rank;

-- II. Derived table with a window function
USE Flight_Operations_Intelligence;

SELECT
    ranked.`Year`,
    ranked.Origin,
    ranked.completed_flights,
    ranked.airport_rank
FROM (
    SELECT
        airport_counts.`Year`,
        airport_counts.Origin,
        airport_counts.completed_flights,
        ROW_NUMBER() OVER (
            PARTITION BY airport_counts.`Year`
            ORDER BY airport_counts.completed_flights DESC, airport_counts.Origin
        ) AS airport_rank
    FROM (
        SELECT
            `Year`,
            Origin,
            COUNT(*) AS completed_flights
        FROM flights_staging
        WHERE Cancelled = 0
        GROUP BY `Year`, Origin
    ) AS airport_counts
) AS ranked
WHERE ranked.airport_rank <= 5
ORDER BY ranked.`Year`, ranked.airport_rank;

-- III. Stored procedure
USE Flight_Operations_Intelligence;

DROP PROCEDURE IF EXISTS q17_top_origin_airports_by_year;

DELIMITER //

CREATE PROCEDURE q17_top_origin_airports_by_year()
BEGIN
    WITH airport_year_counts AS (
        SELECT
            `Year`,
            Origin,
            COUNT(*) AS completed_flights
        FROM flights_staging
        WHERE Cancelled = 0
        GROUP BY `Year`, Origin
    ),
    ranked_airports AS (
        SELECT
            `Year`,
            Origin,
            completed_flights,
            ROW_NUMBER() OVER (
                PARTITION BY `Year`
                ORDER BY completed_flights DESC, Origin
            ) AS airport_rank
        FROM airport_year_counts
    )
    SELECT
        `Year`,
        Origin,
        completed_flights,
        airport_rank
    FROM ranked_airports
    WHERE airport_rank <= 5
    ORDER BY `Year`, airport_rank;
END//

DELIMITER ;

CALL q17_top_origin_airports_by_year();

-- Q18. How did monthly cancellation rates vary by year from 2018–2022?
-- I. Basic aggregation
USE Flight_Operations_Intelligence;

SELECT
    `Year`,
    Month,
    COUNT(*) AS total_flights,
    SUM(Cancelled = 1) AS cancelled_flights,
    ROUND(
        100.0 * SUM(Cancelled = 1) / COUNT(*),
        2
    ) AS cancellation_rate_pct
FROM flights_staging
GROUP BY `Year`, Month
ORDER BY `Year`, Month;

-- II. Derived table (subquery)
USE Flight_Operations_Intelligence;

SELECT
    monthly_rates.`Year`,
    monthly_rates.Month,
    monthly_rates.total_flights,
    monthly_rates.cancelled_flights,
    monthly_rates.cancellation_rate_pct
FROM (
    SELECT
        `Year`,
        Month,
        COUNT(*) AS total_flights,
        SUM(Cancelled = 1) AS cancelled_flights,
        ROUND(
            100.0 * SUM(Cancelled = 1) / COUNT(*),
            2
        ) AS cancellation_rate_pct
    FROM flights_staging
    GROUP BY `Year`, Month
) AS monthly_rates
ORDER BY monthly_rates.`Year`, monthly_rates.Month;

-- III. Reusable view
USE Flight_Operations_Intelligence;

CREATE OR REPLACE VIEW monthly_cancellation_rates AS
SELECT
    `Year`,
    Month,
    COUNT(*) AS total_flights,
    SUM(Cancelled = 1) AS cancelled_flights,
    ROUND(
        100.0 * SUM(Cancelled = 1) / COUNT(*),
        2
    ) AS cancellation_rate_pct
FROM flights_staging
GROUP BY `Year`, Month;

SELECT
    `Year`,
    Month,
    total_flights,
    cancelled_flights,
    cancellation_rate_pct
FROM monthly_cancellation_rates
ORDER BY `Year`, Month;

-- Q19. How did flight volume change each month compared with the same month in the previous year?
-- CTE and a self-join
USE Flight_Operations_Intelligence;

WITH monthly_flights AS (
    SELECT
        `Year`,
        Month,
        COUNT(*) AS flight_count
    FROM flights_staging
    GROUP BY `Year`, Month
)
SELECT
    current_year.`Year` AS comparison_year,
    current_year.Month,
    previous_year.flight_count AS previous_year_flights,
    current_year.flight_count AS current_year_flights,
    current_year.flight_count - previous_year.flight_count AS change_in_flights,
    CASE
        WHEN previous_year.flight_count IS NULL
             OR previous_year.flight_count = 0
        THEN NULL
        ELSE ROUND(
            100.0 * (current_year.flight_count - previous_year.flight_count)
            / previous_year.flight_count,
            2
        )
    END AS change_pct
FROM monthly_flights AS current_year
LEFT JOIN monthly_flights AS previous_year
    ON previous_year.`Year` = current_year.`Year` - 1
   AND previous_year.Month = current_year.Month
WHERE current_year.`Year` BETWEEN 2019 AND 2022
ORDER BY current_year.`Year`, current_year.Month;

-- Q20. Which five operating airlines had the highest on-time arrival rate in each year, 2018–2022?
USE Flight_Operations_Intelligence;

CREATE OR REPLACE VIEW airline_year_otp AS
SELECT
    `Year`,
    DOT_ID_Operating_Airline AS airline_id,
    MAX(Operating_Airline) AS airline,
    COUNT(*) AS flights,
    SUM(ArrDelayMinutes < 15) AS on_time_flights,
    ROUND(100 * AVG(ArrDelayMinutes < 15), 2) AS on_time_pct
FROM flights_staging
WHERE `Year` BETWEEN 2018 AND 2022
  AND DOT_ID_Operating_Airline IS NOT NULL
  AND Cancelled = 0
  AND Diverted = 0
  AND ArrDelayMinutes IS NOT NULL
GROUP BY `Year`, DOT_ID_Operating_Airline
HAVING COUNT(*) >= 1000;

-- I. CTE and window function
WITH ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY `Year`
            ORDER BY on_time_pct DESC, airline_id
        ) AS rn
    FROM airline_year_otp
)
SELECT `Year`, rn AS rank_no, airline, flights, on_time_flights, on_time_pct
FROM ranked
WHERE rn <= 5
ORDER BY `Year`, rn;

-- II. Subquery and window function
SELECT `Year`, rn AS rank_no, airline, flights, on_time_flights, on_time_pct
FROM (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY `Year`
            ORDER BY on_time_pct DESC, airline_id
        ) AS rn
    FROM airline_year_otp
) AS ranked
WHERE rn <= 5
ORDER BY `Year`, rn;

-- III. Stored procedure
DROP PROCEDURE IF EXISTS q20_top_airline_otp;
DELIMITER //
CREATE PROCEDURE q20_top_airline_otp()
BEGIN
    WITH ranked AS (
        SELECT *,
            ROW_NUMBER() OVER (
                PARTITION BY `Year`
                ORDER BY on_time_pct DESC, airline_id
            ) AS rn
        FROM airline_year_otp
    )
    SELECT `Year`, rn AS rank_no, airline, flights, on_time_flights, on_time_pct
    FROM ranked
    WHERE rn <= 5
    ORDER BY `Year`, rn
    LIMIT 15;
END//
DELIMITER ;
CALL q20_top_airline_otp();