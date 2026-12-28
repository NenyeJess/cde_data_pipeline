
WITH source_data AS (
    SELECT * FROM {{ source('s3', 'app_events') }}
),
/*
    Transformations
*/
formatted AS (
    SELECT
            CAST(event_id as string) as event_id,	
            CAST(session_id as string) as session_id,	
            CAST(user_id as string) as user_id,	
            CAST(order_id as string) as order_id,	
            CAST(restaurant_id as string) as restaurant_id,	
            CAST(event_name as string) as event_name,
            CAST(event_timestamp as TIMESTAMP ) as event_timestamp,	
            CAST(ingested_at as TIMESTAMP ) as ingested_at,	
            CAST(promo_code as string) as promo_code,	
            CAST(device_platform as string) as device_platform,
            CAST(app_version as string) as app_version,
            CAST(city as string) as city,
            CAST(event_properties as string) as event_properties
    FROM
        source_data
)
SELECT * FROM formatted