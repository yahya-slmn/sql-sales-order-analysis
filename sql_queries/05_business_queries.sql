-- Total orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM fact_orders;

-- Total delivered quantity
SELECT SUM(delivery_qty) AS total_delivered
FROM fact_orders;

-- Top selling products
SELECT 
    p.product_name,
    SUM(f.order_qty) AS total_orders
FROM fact_orders f
JOIN dim_products p
ON f.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_orders DESC;

-- Orders by city
SELECT 
    c.city,
    COUNT(DISTINCT f.order_id) AS total_orders
FROM fact_orders f
JOIN dim_customers c
ON f.customer_id = c.customer_id
GROUP BY c.city
ORDER BY total_orders DESC;