CREATE TABLE races (
    race_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    track_id INT NOT NULL REFERENCES tracks(track_id) ON DELETE RESTRICT,
    series_id INT NOT NULL REFERENCES series(series_id) ON DELETE RESTRICT,
    year INT NOT NULL CHECK (year >= 1948),  [When Nascar was founded]
    race_num INT NOT NULL CHECK (race_num > 0) 
);
