with 
source 
as (
    select * from {{ source('olist', 'order_items') }}
), 
rename as (
    select 
        order_id,
        NULLIF(order_item_id, '')::INT as order_item_id,
        product_id,
        seller_id,
        NULLIF(shipping_limit_date, '')::timestamp as shipping_limit_date,
        NULLIF(price, '')::numeric(10, 2) as price,
        NULLIF(freight_value, '')::numeric(10, 2) as freight_value
    from source
)
select * from rename