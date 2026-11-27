with source as (
    select * from {{ source('olist', 'products') }}
),
rename as (
    select 
        product_id,
        nullif(product_category_name, '') as product_category_name,
        nullif(product_name_lenght, '')::int as product_name_length,
        nullif(product_description_lenght, '')::int as product_description_lenght,
        nullif(product_photos_qty, '')::int as product_photos_qty,
        nullif(product_weight_g, '')::int as product_weight_g,
        nullif(product_length_cm, '')::int as product_lenght_cm,
        nullif(product_height_cm, '')::int as product_height_cm,
        nullif(product_width_cm, '')::int as product_width_cm    
    from source
)

select * from rename