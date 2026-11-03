-- Sets modified_at to the current time on every UPDATE.
-- Shared by every table in the public schema.
CREATE FUNCTION fn_set_modified_at()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.modified_at = now();
    RETURN NEW;
END;
$$;

ALTER TABLE drivers 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

ALTER TABLE teams 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

ALTER TABLE cars 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

ALTER TABLE manufacturers 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

ALTER TABLE models 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

ALTER TABLE tracks 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

ALTER TABLE series 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

ALTER TABLE driver_teams 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

ALTER TABLE team_cars 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

ALTER TABLE car_models 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

ALTER TABLE races 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

ALTER TABLE race_results 
    ADD COLUMN created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
    ADD COLUMN modified_at TIMESTAMPTZ NOT NULL DEFAULT now();

CREATE TRIGGER tr_drivers_set_modified_at
BEFORE UPDATE ON drivers
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

CREATE TRIGGER tr_teams_set_modified_at
BEFORE UPDATE ON teams
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

CREATE TRIGGER tr_cars_set_modified_at
BEFORE UPDATE ON cars
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

CREATE TRIGGER tr_manufacturers_set_modified_at
BEFORE UPDATE ON manufacturers
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

CREATE TRIGGER tr_models_set_modified_at
BEFORE UPDATE ON models
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

CREATE TRIGGER tr_tracks_set_modified_at
BEFORE UPDATE ON tracks
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

CREATE TRIGGER tr_series_set_modified_at
BEFORE UPDATE ON series
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

CREATE TRIGGER tr_driver_teams_set_modified_at
BEFORE UPDATE ON driver_teams
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

CREATE TRIGGER tr_team_cars_set_modified_at
BEFORE UPDATE ON team_cars
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

CREATE TRIGGER tr_car_models_set_modified_at
BEFORE UPDATE ON car_models
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

CREATE TRIGGER tr_races_set_modified_at
BEFORE UPDATE ON races
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

CREATE TRIGGER tr_race_results_set_modified_at
BEFORE UPDATE ON race_results
FOR EACH ROW
EXECUTE FUNCTION fn_set_modified_at();

