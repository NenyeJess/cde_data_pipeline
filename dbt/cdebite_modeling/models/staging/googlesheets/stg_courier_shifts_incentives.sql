
WITH source_data AS (
    SELECT * FROM {{ source('googlesheets', 'courier_shifts_incentives') }}
),
/*
    Transformations
*/
formatted AS (
    SELECT
            CAST(shift_id as string) as shift_id,	
            CAST(courier_id as string) as courier_id,	
            CAST(city as string) as city,
            CAST(vehicle_type as string) as vehicle_type,	
            CAST(shift_start_ts as TIMESTAMP ) as shift_start_ts,	
            CAST(shift_end_ts as TIMESTAMP ) as shift_end_ts,	
            CAST(base_hourly_rate as int) as base_hourly_rate,	
            CAST(peak_bonus_per_order as int) as peak_bonus_per_order
    FROM
        source_data
)
SELECT * FROM formatted