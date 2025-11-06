{{ config(materialized='view') }}

select
    product_id::integer as product_id,
    category as category,
    weight_range as weight_range,
    daily_price::float as daily_price
from {{ ref('raw_product') }}
