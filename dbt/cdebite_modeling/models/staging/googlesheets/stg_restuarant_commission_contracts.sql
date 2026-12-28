
WITH source_data AS (
    SELECT * FROM {{ source( 'googlesheets', 'restuarant_commission_contracts') }}
),
/*
    Transformations
*/
formatted AS (
    SELECT
           CAST(contract_id as string) as contract_id,
           CAST(restaurant_id as string) as restaurant_id,	
           CAST(restaurant_name as string) as restaurant_name,	
           CAST(commission_pct as DECIMAl)as commission_pct,	
           CAST(onboarding_fee as INT) as onboarding_fee,	
           CAST(effective_from as TIMESTAMP ) as effective_from,
           CAST(effective_to as TIMESTAMP ) as effective_to
    FROM
        source_data
)
SELECT * FROM formatted