with restaurants as (
    select * from {{ ref('dim_restaurant') }}
),
users as (
    select * from {{ ref('dim_usuarios') }}
),
orders as (
    select * from {{ ref('dim_orders') }}
),
order_items as (
    select * from {{ ref('dim_orderItems') }}
),
products as (
    select * from {{ ref('dim_productos') }}
)

select
    orders.order_key,
    restaurants.restaurant_key,
    users.user_key,
    products.product_key,
    order_items.quantity,
    order_items.unit_price,
    order_items.subtotal
from orders
left join restaurants on orders.restaurant_key = restaurants.restaurant_key
left join users on orders.user_key = users.user_key
left join order_items on orders.order_key = order_items.order_key
left join products on order_items.product_key = products.product_key