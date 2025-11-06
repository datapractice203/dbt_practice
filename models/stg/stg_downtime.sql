{{ config(materialized='view') }}

select
    downtime_id as downtime_id,
    product_id::integer as product_id,
    try_to_date(downtime_start) as downtime_start,
    try_to_date(downtime_end) as downtime_end,
    downtime_days::integer as downtime_days
from {{ ref('raw_downtime') }}
