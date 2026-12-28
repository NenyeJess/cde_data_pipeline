
WITH source_data AS (
    SELECT * FROM {{ source('postgres', 'order_items') }}
),
/*
    Transformations
*/
formatted AS (
    SELECT
           CAST(order_item_id as string) as order_item_id,	
           CAST(order_id as string) as order_id,	
           CAST(item_name as string) as item_name,	
           CAST(item_category as string) as item_category,	
           CAST(quantity as int) as quantity,	
           CAST(unit_price as string) as unit_price,	
           CAST(line_total as string) as line_total,
           TRY_CAST(created_at as TIMESTAMP) as created_at
    FROM
        source_data
)
SELECT * FROM formatted