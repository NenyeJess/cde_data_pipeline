--stg_facebook_ads_campaign_history
/*
    Tables
*/
WITH source_data AS (
    SELECT * FROM {{ source( 'googlesheets', 'marketing_campaigns_promos') }}
),
/*
    Transformations
*/
formatted AS (
    SELECT
            CAST(campaign_promo_id as string) as campaign_promo_id,	
            CAST(campaign_name as string) as campaign_name,	
            CAST(UPPER(promo_code) as string) as promo_code,	
            CAST(discount_type as string)as discount_type,	
            CAST(discount_value as int) as discount_value,	
            CAST(min_order_subtotal as int) as min_order_subtotal,	
            TRY_CAST(start_date as TIMESTAMP ) as start_date,	
            TRY_CAST(end_date as TIMESTAMP ) as end_date,	
            CAST(target_city as string)target_city
    FROM
        source_data
)
SELECT * FROM formatted