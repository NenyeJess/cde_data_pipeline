With users AS (
     SELECT * FROM {{ ref ('stg_users') }}
),
app_events as (
        SELECT * FROM {{ref('stg_app_events')}}
)
SELECT 
    u.user_id,
    ae.event_id,
    ae.session_id,
    ae.restaurant_id,	
	u.city,	
    u.signup_at,	
    u.account_status,	
    ae.event_name,	
    ae.event_timestamp,
    ae.ingested_at,	
    ae.promo_code,	
    ae.device_platform,	
    ae.app_version,		
    ae.event_properties,
    u.updated_at
FROM users as u 
    left join app_events as ae 
        on u.user_id = ae.user_id
