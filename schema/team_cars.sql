CREATE TABLE team_cars (
    team_car_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    driver_team_id INT NOT NULL REFERENCES driver_teams(driver_team_id) ON DELETE RESTRICT,
    car_id INT NOT NULL REFERENCES cars(car_id) ON DELETE RESTRICT,
    start_date DATE NOT NULL,
    end_date DATE CHECK (end_date IS NULL OR end_date >= start_date)
);
