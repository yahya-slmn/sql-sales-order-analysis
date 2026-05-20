CREATE TABLE fact_order_lines_raw (
    order_id VARCHAR(20),
    order_placement_date VARCHAR(20),
    mmm_yy VARCHAR(20),
    week_no VARCHAR(10),
    customer_id INT,
    customer_name VARCHAR(100),
    city VARCHAR(100),
    product_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    order_qty INT,
    delivery_qty INT
);
