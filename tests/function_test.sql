SELECT 
    r.year,
    r.race_num,
    rr.start_position,
    rr.finish_position,
    fn_positions_gained(rr.start_position, rr.finish_position) AS positions_gained
FROM race_results rr
JOIN races r ON rr.race_id = r.race_id
WHERE rr.finish_position = 1
ORDER BY r.year DESC, r.race_num DESC
LIMIT 5;

