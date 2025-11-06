{{ config(materialized='view') }}

select
    location_id::integer as location_id,
    location_name as location_name
from {{ ref('raw_location') }}
