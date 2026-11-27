with
source as (
    select * from {{ source('olist', 'order_reviews') }}
),
rename as (
    select 
        review_id, 
        order_id, 
        nullif(review_score, '')::int as review_score,
        nullif(review_comment_title, '') as review_comment_title,
        nullif(review_comment_message, '') as review_comment_message,
        nullif(review_creation_date, '')::date as review_creation_date,
        nullif(review_answer_timestamp, '')::timestamp as review_answer_timestamp  
    from source
)

select * from rename