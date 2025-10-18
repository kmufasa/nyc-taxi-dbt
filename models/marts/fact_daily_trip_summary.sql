{{
    config(
        materialized='table',
        tags=['marts', 'aggregated']
    )
}}

SELECT
    pickup_date,
    pickup_borough,
    pickup_zone,
    
    COUNT(*) as total_trips,
    SUM(passenger_count) as total_passengers,
    ROUND(AVG(trip_distance), 2) as avg_trip_distance,
    ROUND(AVG(trip_duration_minutes), 2) as avg_trip_duration,
    ROUND(AVG(total_amount), 2) as avg_fare_amount,
    ROUND(SUM(total_amount), 2) as total_revenue,
    
    -- Time-based analysis
    COUNT(CASE WHEN EXTRACT(HOUR FROM pickup_datetime) BETWEEN 6 AND 10 THEN 1 END) as morning_trips,
    COUNT(CASE WHEN EXTRACT(HOUR FROM pickup_datetime) BETWEEN 11 AND 15 THEN 1 END) as afternoon_trips,
    COUNT(CASE WHEN EXTRACT(HOUR FROM pickup_datetime) BETWEEN 16 AND 20 THEN 1 END) as evening_trips,
    COUNT(CASE WHEN EXTRACT(HOUR FROM pickup_datetime) BETWEEN 21 AND 23 OR 
                      EXTRACT(HOUR FROM pickup_datetime) BETWEEN 0 AND 5 THEN 1 END) as night_trips

FROM {{ ref('fact_trips') }}
GROUP BY 1, 2, 3