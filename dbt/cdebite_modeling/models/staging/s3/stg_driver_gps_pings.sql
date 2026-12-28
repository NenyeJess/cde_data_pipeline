
WITH source_data AS (
    SELECT * FROM {{ source('s3','driver_gps_pings') }}
),
/*
    Transformations
*/
formatted AS (
    SELECT
            CAST(ping_id as string) as ping_id,	
            CAST(courier_id as string) as courier_id,	
            CAST(order_id as string) as order_id,	
            CAST(ping_timestamp as TIMESTAMP ) as ping_timestamp,	
            CAST(received_at as TIMESTAMP ) as received_at,
            CAST(latitude as string) as latitude,	
            CAST(longitude as string) as longitude,	
            CAST(speed_kmh as int) as speed_kmh,	
            CAST(heading_deg as string)as heading_deg,	
            CAST(accuracy_m as int) as accuracy_m,	
            CAST(courier_status as string) as courier_status,	
            CAST(battery_pct as string) as battery_pct
    FROM
        source_data
)
SELECT * FROM formatted