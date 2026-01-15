with sales as (
    select * from {{ref ('stg_sales')}}
),

unique_customers as (
SELECT 
    customer_id,
    customer_gender,
    customer_age,
    region
FROM sales
QUALIFY ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC) = 1
)

select * from unique_customers