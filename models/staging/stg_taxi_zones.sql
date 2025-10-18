{{
    config(
        materialized='view',
        tags=['staging']
    )
}}

SELECT
    LocationID as location_id,
    Borough as borough,
    Zone as zone,
    service_zone,
    loaded_at
FROM {{ source('raw', 'raw_taxi_zones') }}
WHERE location_id IS NOT NULL