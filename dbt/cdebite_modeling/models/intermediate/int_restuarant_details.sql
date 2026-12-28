WITH restuarants AS (
        SELECT * FROM {{ ref ('stg_restuarants') }}
),
restuarant_commission_contracts AS (
        SELECT * FROM {{ ref ('stg_restuarant_commission_contracts') }} 
),
join_all_details As(
    SELECT 
        r.restaurant_id,	
        r.restaurant_name,
        rcc.contract_id,	
        r.cuisine_type,	
        r.city,	
      	r.avg_prep_time_mins,	
        r.is_active,		
        rcc.commission_pct,	
        rcc.onboarding_fee,
        r.created_at,
        rcc.effective_from,
        rcc.effective_to
    FROM restuarants as r 
        left join restuarant_commission_contracts as rcc 
         on r.restaurant_id = rcc.restaurant_id	
)
SELECT * From join_all_details