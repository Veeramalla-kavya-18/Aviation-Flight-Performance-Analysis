USE Flight_Operations_Intelligence;

CREATE TABLE operating_airlines (
    operating_airline_id BIGINT NOT NULL AUTO_INCREMENT,
    DOT_ID_Operating_Airline BIGINT,
    Operating_Airline VARCHAR(255),
    IATA_Code_Operating_Airline VARCHAR(10),
    Airline_Name VARCHAR(255),
    PRIMARY KEY (operating_airline_id),
    UNIQUE KEY uq_operating_airline_dot (DOT_ID_Operating_Airline)
) ENGINE=InnoDB;