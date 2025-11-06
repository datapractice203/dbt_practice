{{ config(materialized='view') }}

select
    rental_id as rental_id,
    product_id::integer as product_id,
    customer_id::integer as customer_id,
    location_id::integer as location_id,
    try_to_date(start_date) as start_date,
    try_to_date(end_date) as end_date,
    rental_days::integer as rental_days,
    daily_rate::float as daily_rate,
    total_rental_cost::float as total_rental_cost
from {{ ref('raw_rental') }}
