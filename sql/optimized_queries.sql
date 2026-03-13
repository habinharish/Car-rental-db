-- Optimized Query 1: Uses index on reservations.start_date
EXPLAIN ANALYZE
SELECT *
FROM reservations
WHERE start_date = '2024-01-01';


-- Optimized Query 2: Uses materialized view instead of full aggregation
EXPLAIN ANALYZE
SELECT *
FROM mv_vehicle_count_per_location;


-- Optimized Query 3: Uses functional index on LOWER(email)
EXPLAIN ANALYZE
SELECT *
FROM customers
WHERE LOWER(email) = 'john@example.com';