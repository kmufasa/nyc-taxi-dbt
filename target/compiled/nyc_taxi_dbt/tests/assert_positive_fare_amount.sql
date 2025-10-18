-- Custom test to ensure fare amounts are positive
SELECT 
    trip_id,
    total_amount
FROM nyc_taxi.raw.fact_trips
WHERE total_amount < 0