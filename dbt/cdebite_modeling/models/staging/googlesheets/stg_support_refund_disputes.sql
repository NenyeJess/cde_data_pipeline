
WITH source_data AS (
    SELECT * FROM {{ source('googlesheets', 'support_refunds_disputes') }}
),
/*
    Transformations
*/
formatted AS (
    SELECT
        CAST(ticket_id as string) as ticket_id,
        CAST(LOWER(REGEXP_REPLACE(order_id, '[^A-Za-z0-9-]', '')) as string) as order_id,
        CAST(reason as string) as reason,
        CAST(refund_amount as DECIMAl) as refund_amount,
        CAST(status as STRING) as status,
        CAST(created_at as TIMESTAMP )  as created_at
    FROM
        source_data
)
SELECT * FROM formatted