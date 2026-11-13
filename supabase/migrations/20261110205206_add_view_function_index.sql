-- Function: fn_positions_gained
-- Description: Calculates how many positions the driver won or lost since the beginning of the race
CREATE OR REPLACE FUNCTION fn_positions_gained(
    p_start_position INTEGER,
    p_finish_position INTEGER
)
RETURNS INTEGER
LANGUAGE plpgsql  
IMMUTABLE AS $$
BEGIN
    RETURN p_start_position - p_finish_position;
END;
$$;



-- View: vw_driver_race_performance 
-- Description: Dashboard of driver performances across all races 
CREATE VIEW vw_driver_race_performance 
WITH (security_invoker = true) AS 
SELECT 
    r.year AS race_year,
    r.race_num,
    t.track_name,
    t.track_type,
    d.driver_name,
    tm.team_name,
    c.car_num,
    rr.start_position,
    rr.finish_position,
    fn_positions_gained(rr.start_position, rr.finish_position) AS net_positions_gained,
    rr.laps_completed,
    rr.laps_led,
    rr.points_earned,
    rr.status AS finishing_status,
    CASE 
        WHEN rr.finish_position = 1 THEN TRUE 
        ELSE FALSE 
    END AS is_race_winner
FROM race_results rr
JOIN races r ON rr.race_id = r.race_id
JOIN tracks t ON r.track_id = t.track_id
JOIN driver_teams dt ON rr.driver_team_id = dt.driver_team_id
JOIN drivers d ON dt.driver_id = d.driver_id
JOIN teams tm ON dt.team_id = tm.team_id
JOIN cars c ON rr.car_id = c.car_id;


-- Index to race_results finish_position
CREATE INDEX ix_race_results_finish_position ON race_results (finish_position);
