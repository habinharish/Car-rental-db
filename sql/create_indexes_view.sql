-- Index to speed up reservation date searches
CREATE INDEX IF NOT EXISTS idx_reservations_start_date
ON reservations(start_date);


-- Index to optimize vehicle location grouping
CREATE INDEX IF NOT EXISTS idx_vehicles_location
ON vehicles(location_id);


-- Functional index to support LOWER(email) queries
CREATE INDEX IF NOT EXISTS idx_customers_email_lower
ON customers(LOWER(email));


-- Materialized view for vehicle counts per location
CREATE MATERIALIZED VIEW IF NOT EXISTS mv_vehicle_count_per_location AS
SELECT location_id, COUNT(id) AS vehicle_count
FROM vehicles
GROUP BY location_id;