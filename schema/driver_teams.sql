CREATE TABLE driver_teams (
    driver_team_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    driver_id INT NOT NULL REFERENCES drivers(driver_id) ON DELETE RESTRICT,
    team_id INT NOT NULL REFERENCES teams(team_id) ON DELETE RESTRICT,
    CONSTRAINT uq_driver_team UNIQUE (driver_id, team_id)
);
