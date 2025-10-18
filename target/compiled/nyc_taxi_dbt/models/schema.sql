version: 2

models:
  - name: stg_taxi_trips
    description: "Cleaned and standardized taxi trips data"
    columns:
      - name: vendor_id
        description: "The vendor ID"
        tests:
          - not_null
          - accepted_values:
              values: [1, 2]
      - name: pickup_datetime
        tests:
          - not_null
      - name: dropoff_datetime
        tests:
          - not_null
      - name: total_amount
        tests:
          - not_null
          - relationships:
              to: ref('fact_trips')
              field: total_amount

  - name: stg_taxi_zones
    description: "Cleaned taxi zone lookup data"
    columns:
      - name: location_id
        tests:
          - not_null
          - unique

  - name: fact_trips
    description: "Main fact table for taxi trips"
    columns:
      - name: trip_id
        tests:
          - not_null
          - unique
      - name: total_amount
        tests:
          - not_null
          - not_null

  - name: dim_locations
    description: "Dimension table for taxi zones"
    columns:
      - name: location_id
        tests:
          - not_null
          - unique

sources:
  - name: raw
    tables:
      - name: raw_taxi_trips
        columns:
          - name: VendorID
            tests:
              - not_null