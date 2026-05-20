INSERT INTO dim_customers (customer_id, customer_name, city)
SELECT DISTINCT customer_id, customer_name, city
FROM fact_order_lines_raw;

INSERT INTO dim_products (product_id, product_name, category)
SELECT DISTINCT product_id, product_name, category
FROM fact_order_lines_raw;

INSERT INTO dim_dates (date, mmm_yy, week_no)
SELECT DISTINCT order_placement_date, mmm_yy, week_no
FROM fact_order_lines_raw;