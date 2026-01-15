import psycopg2

conn = psycopg2.connect(
    database = 'ecom_db',
    user = 'admin',
    password= 'admin',
    host= 'localhost',
    port = '5432'
)

cursor = conn.cursor()

with open ("sales.csv") as f:
    sql = """COPY raw_ecommerce_sales(
    order_id, customer_id, product_id, category, price, 
    discount, quantity, payment_method, order_date, 
    delivery_time_days, region, returned, total_amount, 
    shipping_cost, profit_margin, customer_age, customer_gender
)
FROM STDIN 
DELIMITER ',' 
CSV HEADER;"""

    cursor.copy_expert(sql, f)

conn.commit()


cursor.close()
conn.close()