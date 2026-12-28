
WITH source_data AS (
    SELECT * FROM {{ source('postgres', 'payments') }}
),
/*
    Transformations
*/
formatted AS (
    SELECT
            CAST(payment_id as string) as payment_id,	
            CAST(order_id as string) as order_id,	
            CAST(payment_method as string) as payment_method,	
            CAST(payment_status as string) as payment_status,	
            CAST(amount as decimal) as amount,	
            CAST(currency as string ) as currency,	
            CAST(provider_txn_ref as string) as provider_txn_ref,	
            CAST(attempt_number as int ) as attempt_number,	
            TRY_CAST(created_at as TIMESTAMP ) as created_at,	
            TRY_CAST(updated_at as TIMESTAMP ) as updated_at
    FROM
        source_data
)
SELECT * FROM formatted