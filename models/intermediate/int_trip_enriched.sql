{{
    config(
        materialized='table',
        tags=['intermediate']
    )
}}

WITH trips AS (
    SELECT * FROM {{ ref('stg_taxi_trips') }}
),
zones AS (
    SELECT * FROM {{ ref('stg_taxi_zones') }}
)

SELECT
    t.*,
    pickup_zone.borough as pickup_borough,
    pickup_zone.zone as pickup_zone,
    dropoff_zone.borough as dropoff_borough,
    dropoff_zone.zone as dropoff_zone,
    DATEDIFF('minute', t.pickup_datetime, t.dropoff_datetime) as trip_duration_minutes,
    CASE 
        WHEN t.trip_duration_minutes > 0 
        THEN ROUND(t.trip_distance / NULLIF(t.trip_duration_minutes, 0) * 60, 2)
        ELSE 0 
    END as avg_speed_mph,
    CASE 
        WHEN t.trip_duration_minutes > 0 
        THEN ROUND(t.fare_amount / NULLIF(t.trip_duration_minutes, 0), 2)
        ELSE 0 
    END as fare_per_minute
FROM trips t
LEFT JOIN zones pickup_zone ON t.pickup_location_id = pickup_zone.location_id
LEFT JOIN zones dropoff_zone ON t.dropoff_location_id = dropoff_zone.location_id
WHERE t.pickup_datetime < t.dropoff_datetime
  AND t.trip_duration_minutes BETWEEN 1 AND 180  -- Valid trip duration
  AND t.trip_distance BETWEEN 0.1 AND 100        -- Valid trip distance