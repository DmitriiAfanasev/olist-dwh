with 
source as(
    select * from {{ source('olist', 'geolocation') }}
),

rename as (
    select 
        geolocation_zip_code_prefix,
        nullif(geolocation_lat, '')::double precision as geolocation_lat,
        nullif(geolocation_lng, '')::double precision as geolocation_lng,
        nullif(geolocation_city, '') as geolocation_city,
        nullif(geolocation_state, '') as geolocation_state
    from source
)

select * from rename