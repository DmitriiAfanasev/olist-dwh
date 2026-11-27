with 
source as (
    select * from {{ source('olist', 'order_payments') }}
), 

rename as (
    select 
        order_id, 
        nullif(payment_sequential, '')::int as payment_sequential,
        nullif(payment_type, '') as payment_type,
        nullif(payment_installments, '')::int as payment_installments,
        nullif(payment_value, '')::numeric(10, 2) as payment_value
    from source
)

select * from rename