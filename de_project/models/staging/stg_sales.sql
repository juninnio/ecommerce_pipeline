with source as (
    select * from {{ source('raw_sales', 'raw_ecommerce_sales') }}
),

renamed as (
    select
        -- IDs
        order_id,
        customer_id,
        product_id,

        -- Dates
        order_date,

        -- Business Logic & Dimensions
        category,
        region,
        payment_method,
        customer_gender,
        customer_age,

        -- Metrics (Casting to consistent types)
        price::float as unit_price,
        discount::float as discount_percentage,
        quantity::int as quantity,
        total_amount::float as total_amount,
        shipping_cost::float as shipping_cost,
        profit_margin::float as profit_margin,
        delivery_time_days::int as delivery_time_days,

        -- Boolean Conversion
        case 
            when returned = 'Yes' then true 
            else false 
        end as is_returned

    from source
)

select * from renamed