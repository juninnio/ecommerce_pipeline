with sales as (
    select * from {{ref('stg_sales')}}
),

products as (
    select 
        product_id,
        category,
        unit_price

    from sales
)

select * from products 