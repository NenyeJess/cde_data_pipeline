
WITH source_data AS (
    SELECT * FROM {{ source('postgres', 'restaurants') }}
),
/*
    Transformations
*/
formatted AS (
    SELECT
            CAST(restaurant_id as string) as restaurant_id,	
            CAST(restaurant_name as string)restaurant_name,	
            CAST(cuisine_type as string)cuisine_type,	
            CAST(city as string) as city,	
            CAST(street_address as string) as street_address,	
            CAST(longitude as string)latitude,	
            CAST(longitude as string)longitude,	
            CAST(avg_prep_time_mins as int)avg_prep_time_mins,	
            CAST(is_active as string) as is_active,	
            CAST(created_at as TIMESTAMP ) as created_at,	
            CAST(updated_at as TIMESTAMP ) as updated_at
    FROM
        source_data
)
SELECT * FROM formatted