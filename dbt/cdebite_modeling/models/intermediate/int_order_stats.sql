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
join_all_details AS(
    SELECT
            o.order_id,
            o.delivery_fee,
            o.discount_amount,
            o.total_amount,
            p.amount,
            p.attempt_number as payment_attempt_number,
            ifnull (r.refund_amount,0) as refund_amount,
            m.discount_value as promo_discount_value,
            m.min_order_subtotal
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
SELECT * FROM join_all_details