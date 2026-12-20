USE Flight_Operations_Intelligence;

CREATE TABLE airports (
    airport_id BIGINT NOT NULL,
    airport_code VARCHAR(10),
    city_market_id BIGINT,
    city_name VARCHAR(255),
    state_code VARCHAR(10),
    state_fips INT,
    state_name VARCHAR(100),
    wac INT,
    PRIMARY KEY (airport_id)
) ENGINE=InnoDB;