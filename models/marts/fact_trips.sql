{{
    config(
        materialized='table',
        tags=['marts', 'fact']
    )
}}

SELECT
    -- Surrogate key
    {{ dbt_utils.generate_surrogate_key(['vendor_id', 'pickup_datetime', 'pickup_location_id']) }} as trip_id,
    
    -- Business keys
    vendor_id,
    pickup_location_id,
    dropoff_location_id,
    
    -- Dates and times
    pickup_datetime,
    dropoff_datetime,
    DATE(pickup_datetime) as pickup_date,
    
    -- Trip details
    passenger_count,
    trip_distance,
    trip_duration_minutes,
    avg_speed_mph,
    
    -- Payment details
    payment_type,
    fare_amount,
    extra,
    mta_tax,
    tip_amount,
    tolls_amount,
    improvement_surcharge,
    congestion_surcharge,
    airport_fee,
    total_amount,
    fare_per_minute,
    
    -- Location details
    pickup_borough,
    pickup_zone,
    dropoff_borough,
    dropoff_zone,
    
    -- Metadata
    loaded_at

FROM {{ ref('int_trip_enriched') }}