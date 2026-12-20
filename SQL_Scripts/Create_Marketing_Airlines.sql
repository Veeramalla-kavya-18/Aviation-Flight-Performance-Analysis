USE Flight_Operations_Intelligence;

CREATE TABLE marketing_airlines (
    marketing_airline_id BIGINT NOT NULL AUTO_INCREMENT,
    DOT_ID_Marketing_Airline BIGINT,
    Marketing_Airline_Network VARCHAR(10),
    IATA_Code_Marketing_Airline VARCHAR(10),
    PRIMARY KEY (marketing_airline_id),
    UNIQUE KEY uq_marketing_airline_dot (DOT_ID_Marketing_Airline)
) ENGINE=InnoDB;