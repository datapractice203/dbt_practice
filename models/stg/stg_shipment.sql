{{ config(materialized='view') }}

select
    shipment_id as shipment_id,
    rental_id as rental_id,
    product_id::integer as product_id,
    customer_id::integer as customer_id,
    try_to_date(order_date) as order_date,
    try_to_date(delivery_date) as delivery_date,
    destination_city as destination_city,
    destination_zip as destination_zip
from {{ ref('raw_shipment') }}
