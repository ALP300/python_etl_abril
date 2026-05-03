with source as (
    select
        *  
    from {{ source('public', 'orders') }}
)

select
    order_id as order_key,
    user_id as user_key,
    restaurant_id as restaurant_key,
    order_date as order_date,
    total_amount as total_amount,
    status as status
from source
