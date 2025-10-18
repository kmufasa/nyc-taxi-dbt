{{
    config(
        materialized='table',
        tags=['marts', 'dimension']
    )
}}

SELECT
    location_id,
    borough,
    zone,
    service_zone,
    loaded_at
FROM {{ ref('stg_taxi_zones') }}