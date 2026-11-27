with 
source as (
    select * from {{ source('olist', 'customers') }}
),

renamed as (
    select 
        customer_id,
        customer_unique_id,
        NULLIF(customer_zip_code_prefix, '') as customer_zip_code,
        NULLIF(customer_city, '') as customer_city,
        NULLIF(customer_state, '') as customer_state

    from source
)

select * from renamed