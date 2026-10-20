CREATE TABLE drivers (
    driver_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    driver_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE teams (
    team_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE tracks (
    track_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    track_name VARCHAR(100) NOT NULL UNIQUE,
    track_type VARCHAR(50) NOT NULL
);

CREATE TABLE cars (
    car_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    car_num VARCHAR(10) NOT NULL UNIQUE
);

CREATE TABLE manufacturers (
    manufacturer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    manufacturer_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE models (
    model_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    manufacturer_id INT NOT NULL REFERENCES manufacturers(manufacturer_id) ON DELETE RESTRICT,
    model_name VARCHAR(100) NOT NULL
);

CREATE TABLE series (
    series_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    series_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE races (
    race_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    track_id INT NOT NULL REFERENCES tracks(track_id) ON DELETE RESTRICT,
    series_id INT NOT NULL REFERENCES series(series_id) ON DELETE RESTRICT,
    year INT NOT NULL CHECK (year >= 1948),  --[When Nascar was founded]
    race_num INT NOT NULL CHECK (race_num > 0) 
);

CREATE TABLE car_models (
    car_model_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    car_id INT NOT NULL REFERENCES cars(car_id) ON DELETE RESTRICT,
    model_id INT NOT NULL REFERENCES models(model_id) ON DELETE RESTRICT,
    start_date DATE NOT NULL,
    end_date DATE CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE driver_teams (
    driver_team_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    driver_id INT NOT NULL REFERENCES drivers(driver_id) ON DELETE RESTRICT,
    team_id INT NOT NULL REFERENCES teams(team_id) ON DELETE RESTRICT,
    CONSTRAINT uq_driver_team UNIQUE (driver_id, team_id)
);

CREATE TABLE team_cars (
    team_car_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    driver_team_id INT NOT NULL REFERENCES driver_teams(driver_team_id) ON DELETE RESTRICT,
    car_id INT NOT NULL REFERENCES cars(car_id) ON DELETE RESTRICT,
    start_date DATE NOT NULL,
    end_date DATE CHECK (end_date IS NULL OR end_date >= start_date)
);


CREATE TABLE race_results (
    result_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    race_id INT NOT NULL REFERENCES races(race_id) ON DELETE RESTRICT,
    driver_team_id INT NOT NULL REFERENCES driver_teams(driver_team_id) ON DELETE RESTRICT,
    car_id INT NOT NULL REFERENCES cars(car_id) ON DELETE RESTRICT,
    start_position INT NOT NULL CHECK (start_position > 0),
    finish_position INT NOT NULL CHECK (finish_position > 0),
    laps_completed INT NOT NULL CHECK (laps_completed >= 0),
    laps_led INT NOT NULL CHECK (laps_led >= 0 AND laps_led <= laps_completed),
    status VARCHAR(50) NOT NULL,
    points_earned INT NOT NULL CHECK (points_earned >= 0)
);
