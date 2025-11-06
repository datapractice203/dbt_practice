{{ config(materialized='view') }}

select
    customer_id::integer as customer_id,
    business_name as business_name,
    contact_name as contact_name
from {{ ref('raw_customer') }}
