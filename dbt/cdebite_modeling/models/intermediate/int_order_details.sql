with orders AS (
    SELECT * FROM {{ ref ('stg_orders') }}
),
order_items AS (
    SELECT * FROM {{ ref ('stg_order_items') }}
),
payments AS (
    SELECT * FROM {{ ref ('stg_payments') }}
),
refund_incentives AS (
    SELECT * FROM {{ ref('stg_support_refund_disputes') }}
),
marketing_campaigns_promos AS (
    SELECT * FROM {{ref('stg_marketing_campaigns_promos')}}
),

join_all_details AS (

    SELECT 
            o.order_id,
            o.user_id,
            o.restaurant_id,	
            o.courier_id,	
            o.promo_code,	
            o.order_status,		
            o.placed_at,	
            o.preparing_at,	
            o.picked_up_at,	
            o.delivered_at,	
            o.cancelled_at,	
            o.updated_at,
            oi.order_item_id,
            oi.item_name,
            oi.item_category,
            p.payment_id,
            p.payment_status,
            p.currency,
            p.provider_txn_ref,
            p.attempt_number,
            r.ticket_id,
            r.reason as refund_reason,
            r.status as refund_status,
            m.campaign_name,
            m.discount_type,
            m.start_date as promo_start_date,
            m.end_date as promo_end_date,
            m.target_city,
            GREATEST(
            o.updated_at,
            oi.created_at,
            p.updated_at
         ) AS order_updated_at
    FROM orders as o
        left join order_items as oi 
            on o.order_id = oi.order_id
        left join payments as p
            on o.order_id =  p.order_id
        left join refund_incentives as r
            on o.order_id = r.order_id
        left join marketing_campaigns_promos as m 
            on o.promo_code = m.promo_code 


)

SELECT * From join_all_details