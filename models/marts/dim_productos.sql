with source as (
    select
        *  
    from {{ source('public', 'products') }}
)

select
    product_id as product_key,
    restaurant_id as restaurant_key,
    category_id as category_key,
    product_name as name,
    price as price,
    description as description,
    is_available as is_available
from source
