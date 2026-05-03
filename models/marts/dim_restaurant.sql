with source as (
    select
        *  
    from {{ source('public', 'restaurants') }}
)

select
    restaurant_id as restaurant_key,
    restaurant_name as name,
    cuisine_type as type,
    address as address
from source

