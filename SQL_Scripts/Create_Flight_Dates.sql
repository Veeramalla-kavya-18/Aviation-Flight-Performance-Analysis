USE Flight_Operations_Intelligence;

CREATE TABLE flight_dates (
    FlightDate DATE NOT NULL,
    `Year` SMALLINT,
    Quarter TINYINT,
    Month TINYINT,
    DayofMonth TINYINT,
    DayOfWeek TINYINT,
    PRIMARY KEY (FlightDate)
) ENGINE=InnoDB;