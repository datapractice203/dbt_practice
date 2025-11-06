{{ config(materialized='view') }}

select
    year::integer as year,
    category as category,
    weight_range as weight_range,
    target_revenue::float as target_revenue
from {{ ref('raw_rental_target') }}
