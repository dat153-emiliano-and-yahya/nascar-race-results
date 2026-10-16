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
