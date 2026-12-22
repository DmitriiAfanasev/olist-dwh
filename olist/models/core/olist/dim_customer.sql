{{ config(materialized='table') }}


with customers_with_orders as (
    select 
        c.customer_unique_id,
        c.customer_zip_code,
        c.customer_city,
        c.customer_state,
        o.order_purchase_ts as last_order_ts
    from {{ ref('stg_customers') }} c
    join {{ ref('stg_orders') }} o
        on o.customer_id = c.customer_id
),

ranked as (
    select
        *,
        row_number() over (
            partition by cwo.customer_unique_id order by cwo.last_order_ts
        ) as row_n
    from customers_with_orders cwo
)

select
    r.customer_unique_id,
    r.customer_zip_code,
    r.customer_city,
    r.customer_state,
    r.last_order_ts
from ranked r
where row_n = 1