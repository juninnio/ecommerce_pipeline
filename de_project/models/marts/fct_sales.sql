with sales as (
    select * from {{ ref('stg_sales') }}
)

SELECT
        order_id,
        customer_id,
        product_id,

        order_date,
        total_amount,
        quantity,
        (unit_price * quantity * discount_percentage) as discount_amount,
        profit_margin,
        is_returned,
        shipping_cost,
        delivery_time_days

from sales