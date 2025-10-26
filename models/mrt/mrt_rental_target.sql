{{ config(materialized='view') }}

select
    *
from {{ ref('stg_rental_target') }}
