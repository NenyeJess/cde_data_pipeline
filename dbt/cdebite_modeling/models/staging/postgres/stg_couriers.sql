
WITH source_data AS (
    SELECT * FROM {{ source( 'postgres', 'couriers') }}
),
/*
    Transformations
*/
fix_phone AS(
    SELECT
        courier_id,
        REGEXP_REPLACE(
    REPLACE(
        SPLIT_PART(phone_number, 'x', 1),'(', ''),'[).]', '-'  ) as phone_number
    FROM source_data
),
formatted AS (
    SELECT
        CAST(s.courier_id as string) as courier_id,	
        CAST(full_name as string) as full_name,	
        CAST(f.phone_number as string)phone_number,	
        CAST(city as string)city,
        CAST(vehicle_type as string) as vehicle_type,	
        CAST(created_at as TIMESTAMP) as created_at
    FROM
        source_data s
        inner join fix_phone f on s.courier_id = f.courier_id
)
SELECT * FROM formatted