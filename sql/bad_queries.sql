-- Bad Query 1: Full table scan on reservations (no index usage)
EXPLAIN ANALYZE
SELECT *
FROM reservations
WHERE start_date = '2024-01-01';


-- Bad Query 2: Aggregation on vehicles table
EXPLAIN ANALYZE
SELECT location_id, COUNT(id) AS vehicle_count
FROM vehicles
GROUP BY location_id;


-- Bad Query 3: Function prevents normal index usage
EXPLAIN ANALYZE
SELECT *
FROM customers
WHERE LOWER(email) = 'john@example.com';