
WITH source_data AS (
    SELECT * FROM {{ source('postgres', 'orders') }}
),
/*
    Transformations
*/
formatted AS (
    SELECT
        CAST(order_id as string)AS order_id	,
        CAST(user_id as string) as user_id,	
        CAST(restaurant_id as string) as restaurant_id,	
        CAST(delivery_latitude as string) as delivery_latitude,	
        CAST(delivery_longitude as string) as delivery_longitude,	
        CAST(courier_id as string) as courier_id,	
        CAST(UPPER(promo_code) as string) as promo_code,	
        CAST(order_status as string) as order_status,	
        CAST(subtotal_amount as decimal) as subtotal_amount	,
        CAST(delivery_fee as decimal)delivery_fee,	
        CAST(discount_amount as decimal) as discount_amount,	
        CAST(total_amount as decimal) as total_amount,	
        TRY_CAST(placed_at as TIMESTAMP) as placed_at,
        TRY_CAST(preparing_at as TIMESTAMP ) as preparing_at,	
        TRY_CAST(picked_up_at as TIMESTAMP ) as picked_up_at,	
        TRY_CAST(delivered_at as TIMESTAMP ) as delivered_at,	
        TRY_CAST(cancelled_at as TIMESTAMP ) as cancelled_at,	
        CAST(updated_at as TIMESTAMP ) as updated_at
    FROM
        source_data
)
SELECT * FROM formatted