EXPLAIN ANALYZE 
SELECT * 
FROM race_results 
WHERE finish_position = 1;

--Execution time without the index was 2.273 ms vs 1.057 ms with it, so it is faster. 