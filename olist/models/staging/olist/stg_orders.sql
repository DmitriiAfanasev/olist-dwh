with 
source as (
    select * from {{ source('olist', 'orders') }}
),


renamed as (
    select 
        order_id,
        customer_id,
        order_status,
        NULLIF(order_purchase_timestamp, '')::timestamp as order_purchase_ts,
        NULLIF(order_approved_at, '')::timestamp as order_approved_ts,
        NULLIF(order_delivered_carrier_date, '')::timestamp as order_delivered_carrier_ts,
        NULLIF(order_delivered_customer_date, '')::timestamp as order_delivered_customer_ts,
        NULLIF(order_estimated_delivery_date, '')::date as order_estimated_delivery_date
    from source
)

select * from renamed