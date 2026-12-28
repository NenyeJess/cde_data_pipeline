with couriers as (
    SELECT * FROM {{ref('stg_couriers')}}
),
driver_gps_ping as (
    SELECT * FROM {{ref('stg_driver_gps_pings')}}
),

join_all_details as (SELECT 
    c.courier_id,
    c.full_name,
    c.phone_number,
    c.city,
    c.vehicle_type,	
    d.ping_id,	
    d.order_id,		
    d.speed_kmh,
    d.accuracy_m,	
    d.courier_status,	
    d.battery_pct,
    c.created_at,
    d.ping_timestamp
FROM
    couriers as c 
        left join driver_gps_ping  as d
            on c.courier_id = d.courier_id 
)
SELECT * FROM join_all_details