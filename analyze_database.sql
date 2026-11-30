
-- Q1: Which 10 race performances between 2021 and 2024 saw a driver gain the most positions from their starting spot to their finishing spot?
-- Techniques: User-defined function (fn_positions_gained), INNER JOIN, Basic retrieval (SELECT, FROM, WHERE, ORDER BY)

SELECT
    r.year AS season,
    r.race_num,
    t.track_name,
    d.driver_name,
    rr.start_position,
    rr.finish_position,
    fn_positions_gained(rr.start_position, rr.finish_position) AS positions_gained
FROM race_results rr
INNER JOIN races r ON rr.race_id = r.race_id
INNER JOIN tracks t ON r.track_id = t.track_id
INNER JOIN driver_teams dt ON rr.driver_team_id = dt.driver_team_id
INNER JOIN drivers d ON dt.driver_id = d.driver_id
WHERE r.year >= 2021
  AND rr.start_position IS NOT NULL
  AND rr.finish_position IS NOT NULL
ORDER BY positions_gained DESC, rr.finish_position
LIMIT 10;


-- Q2: What were Kyle Larson's Cup Series race wins, ordered chronologically by season and race number?
-- Techniques: Database view (vw_driver_race_performance), Basic retrieval (SELECT, FROM, WHERE, ORDER BY)

SELECT
    race_year,
    race_num,
    track_name,
    team_name,
    start_position,
    finish_position,
    net_positions_gained,
    laps_led,
    points_earned,
    is_race_winner
FROM vw_driver_race_performance
WHERE driver_name = 'Kyle Larson'
  AND finish_position = 1
ORDER BY race_year, race_num;


-- Q3: Which drivers have won at least 5 NASCAR Cup Series races and what is their average starting position and total laps led?
-- Techniques: Grouping (GROUP BY with HAVING), INNER JOIN, Basic retrieval (SELECT, FROM, WHERE, ORDER BY)

SELECT
    d.driver_name,
    COUNT(*) AS total_wins,
    ROUND(AVG(rr.start_position)::numeric, 2) AS avg_start_position,
    SUM(rr.laps_led) AS total_laps_led
FROM race_results rr
INNER JOIN races r ON rr.race_id = r.race_id
INNER JOIN driver_teams dt ON rr.driver_team_id = dt.driver_team_id
INNER JOIN drivers d ON dt.driver_id = d.driver_id
  AND rr.finish_position = 1
GROUP BY d.driver_id, d.driver_name
HAVING COUNT(*) >= 5
ORDER BY total_wins DESC, total_laps_led DESC;


-- Q4: Which tracks have hosted fewer than 5 Cup Series races (including tracks with zero races)?
-- Techniques: LEFT JOIN, Grouping (GROUP BY with HAVING), Basic retrieval (SELECT, FROM, ORDER BY)

SELECT
    t.track_name,
    COUNT(r.race_id) AS races_hosted
FROM tracks t
LEFT JOIN races r
    ON t.track_id = r.track_id
GROUP BY t.track_id, t.track_name
HAVING COUNT(r.race_id) < 5
ORDER BY races_hosted, t.track_name;






-- Q5: Who were the top 3 drivers with the most points in each NASCAR Cup Series season, and how many wins did they have?
-- Techniques: CTE (WITH), Window function (RANK() OVER PARTITION BY), INNER JOIN, Grouping (GROUP BY)

WITH season_driver_points AS (
    SELECT
        r.year AS season,
        d.driver_name,
        SUM(rr.points_earned) AS total_points,
        COUNT(*) FILTER (WHERE rr.finish_position = 1) AS wins
    FROM race_results rr
    INNER JOIN races r ON rr.race_id = r.race_id
    INNER JOIN driver_teams dt ON rr.driver_team_id = dt.driver_team_id
    INNER JOIN drivers d ON dt.driver_id = d.driver_id
    GROUP BY r.year, d.driver_id, d.driver_name
),
ranked_season_drivers AS (
    SELECT
        season,
        driver_name,
        total_points,
        wins,
        RANK() OVER (
            PARTITION BY season
            ORDER BY total_points DESC
        ) AS season_rank
    FROM season_driver_points
)
SELECT
    season,
    season_rank,
    driver_name,
    total_points,
    wins
FROM ranked_season_drivers
WHERE season_rank <= 3
ORDER BY season DESC, season_rank;





-- Q6: For each race in 2024, how did the race winner's net positions gained compare to the average net positions gained across all drivers in that same race?
-- Techniques: Database view (vw_driver_race_performance), Window function (AVG() OVER PARTITION BY), CTE (WITH)

WITH race_level_averages AS (
    SELECT
        race_year,
        race_num,
        track_name,
        driver_name,
        team_name,
        start_position,
        finish_position,
        net_positions_gained,
        ROUND(
            (AVG(net_positions_gained) OVER (
                PARTITION BY race_year, race_num
            ))::numeric, 2 ) AS race_avg_positions_gained
    FROM vw_driver_race_performance
    WHERE race_year = 2024
      AND net_positions_gained IS NOT NULL
)
SELECT
    race_year,
    race_num,
    track_name,
    driver_name AS race_winner,
    team_name,
    start_position,
    net_positions_gained AS winner_positions_gained,
    race_avg_positions_gained
FROM race_level_averages
WHERE finish_position = 1
ORDER BY race_num;









-- Q7: Which drivers have won a Cup Series race at both Daytona and Talladega?
-- Techniques: Set operator (INTERSECT), INNER JOIN, Basic retrieval (SELECT, FROM, WHERE, ORDER BY)

SELECT DISTINCT d.driver_name
FROM race_results rr
INNER JOIN races r ON rr.race_id = r.race_id
INNER JOIN tracks t ON r.track_id = t.track_id
INNER JOIN driver_teams dt ON rr.driver_team_id = dt.driver_team_id
INNER JOIN drivers d ON dt.driver_id = d.driver_id
WHERE rr.finish_position = 1
  AND t.track_name ILIKE '%Daytona%'

INTERSECT

SELECT DISTINCT d.driver_name
FROM race_results rr
INNER JOIN races r ON rr.race_id = r.race_id
INNER JOIN tracks t ON r.track_id = t.track_id
INNER JOIN driver_teams dt ON rr.driver_team_id = dt.driver_team_id
INNER JOIN drivers d ON dt.driver_id = d.driver_id
WHERE rr.finish_position = 1
  AND t.track_name ILIKE '%Talladega%'
ORDER BY driver_name;


-- Q8: Which drivers led at least 50 laps in a 2024 race without winning that race?
-- Techniques: Set operator (EXCEPT), INNER JOIN, Basic retrieval (SELECT, FROM, WHERE, ORDER BY)

SELECT
    r.race_num,
    t.track_name,
    d.driver_name
FROM race_results rr
INNER JOIN races r ON rr.race_id = r.race_id
INNER JOIN tracks t ON r.track_id = t.track_id
INNER JOIN driver_teams dt ON rr.driver_team_id = dt.driver_team_id
INNER JOIN drivers d ON dt.driver_id = d.driver_id
WHERE r.year = 2024
  AND rr.laps_led >= 50

EXCEPT

SELECT
    r.race_num,
    t.track_name,
    d.driver_name
FROM race_results rr
INNER JOIN races r ON rr.race_id = r.race_id
INNER JOIN tracks t ON r.track_id = t.track_id
INNER JOIN driver_teams dt ON rr.driver_team_id = dt.driver_team_id
INNER JOIN drivers d ON dt.driver_id = d.driver_id
WHERE r.year = 2024
  AND rr.finish_position = 1
ORDER BY race_num, driver_name;


-- Q9: Which race winners in 2024 won despite starting further back than the average starting position of all race winners that season?
-- Techniques: Subquery, User-defined function (fn_positions_gained), INNER JOIN, Basic retrieval (SELECT, FROM, WHERE, ORDER BY)

SELECT
    r.year AS season,
    r.race_num,
    t.track_name,
    d.driver_name,
    rr.start_position,
    rr.finish_position,
    fn_positions_gained(rr.start_position, rr.finish_position) AS positions_gained
FROM race_results rr
INNER JOIN races r ON rr.race_id = r.race_id
INNER JOIN tracks t ON r.track_id = t.track_id
INNER JOIN driver_teams dt ON rr.driver_team_id = dt.driver_team_id
INNER JOIN drivers d ON dt.driver_id = d.driver_id
WHERE r.year = 2024
  AND rr.finish_position = 1
  AND rr.start_position > (
      SELECT AVG(rr_sub.start_position)
      FROM race_results rr_sub
      INNER JOIN races r_sub ON rr_sub.race_id = r_sub.race_id
      WHERE r_sub.year = 2024
        AND rr_sub.finish_position = 1
        AND rr_sub.start_position IS NOT NULL
  )
ORDER BY rr.start_position DESC, r.race_num;


-- Q10: Which car models have recorded at least 10 Cup Series race wins, and what is their overall win percentage across all starts?
-- Techniques: CTE (WITH), INNER JOIN, Grouping (GROUP BY with HAVING), Basic retrieval (SELECT, FROM, WHERE, ORDER BY)

WITH model_performance AS (
    SELECT
        m.model_name,
        COUNT(*) AS total_starts,
        COUNT(*) FILTER (WHERE rr.finish_position = 1) AS total_wins,
        SUM(rr.laps_led) AS total_laps_led
    FROM race_results rr
    INNER JOIN races r ON rr.race_id = r.race_id
    INNER JOIN car_models cm ON rr.car_id = cm.car_id
        AND r.year BETWEEN EXTRACT(YEAR FROM cm.start_date) AND EXTRACT(YEAR FROM cm.end_date)
    INNER JOIN models m ON cm.model_id = m.model_id
    GROUP BY m.model_id, m.model_name
    HAVING COUNT(*) FILTER (WHERE rr.finish_position = 1) >= 10
)
SELECT
    model_name,
    total_starts,
    total_wins,
    ROUND(100.0 * total_wins / total_starts, 2) AS win_percentage,
    total_laps_led
FROM model_performance
ORDER BY total_wins DESC, win_percentage DESC;
