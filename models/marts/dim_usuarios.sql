with source as (
    select
        *  
    from {{ source('public', 'users') }}
)

select
    user_id as user_key,
    username as username,
    email as email,
    first_name as first_name,
    last_name as last_name
from source