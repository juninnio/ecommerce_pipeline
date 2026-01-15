CREATE TABLE raw_ecommerce_sales (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    price NUMERIC(10, 2),
    discount NUMERIC(5, 2),
    quantity INTEGER,
    payment_method VARCHAR(30),
    order_date DATE,
    delivery_time_days INTEGER,
    region VARCHAR(50),
    returned VARCHAR(3),
    total_amount NUMERIC(12, 2),
    shipping_cost NUMERIC(10, 2),
    profit_margin NUMERIC(10, 2),
    customer_age INTEGER,
    customer_gender VARCHAR(20)
);