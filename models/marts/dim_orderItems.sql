with source as (
    select
        *  
    from {{ source('public', 'order_items') }}
)

select
    order_item_id as order_item_key,
    order_id as order_key,
    product_id as product_key,
    quantity as quantity,
    unit_price as unit_price,
    subtotal as subtotal
    
from source