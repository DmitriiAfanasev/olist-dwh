with source as (
    select * from {{ source('olist', 'product_category_translation') }}
),
rename as (
    select
        nullif(U&"\FEFFproduct_category_name", '') as product_category_name,
        nullif(product_category_name_english, '') as product_category_name_english
    from source
)

select * from rename