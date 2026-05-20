-- FINAL SALES ORDER ANALYSIS

-- 1. OVERALL BUSINESS PERFORMANCE

SELECT 
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(order_qty) AS total_order_quantity,
    SUM(delivery_qty) AS total_delivered_quantity,
    ROUND(
        (SUM(delivery_qty) / SUM(order_qty)) * 100,
        2
    ) AS overall_delivery_percentage
FROM fact_order_lines_raw;

-- 2. TOP 10 PRODUCTS BY ORDER VOLUME

SELECT 
    product_name,
    category,
    SUM(order_qty) AS total_ordered_quantity,
    SUM(delivery_qty) AS total_delivered_quantity
FROM fact_order_lines_raw
GROUP BY product_name, category
ORDER BY total_ordered_quantity DESC
LIMIT 10;

-- 3. CATEGORY PERFORMANCE ANALYSIS

SELECT 
    category,
    COUNT(DISTINCT product_id) AS total_products,
    SUM(order_qty) AS total_orders,
    SUM(delivery_qty) AS total_deliveries,
    ROUND(
        (SUM(delivery_qty) / SUM(order_qty)) * 100,
        2
    ) AS delivery_percentage
FROM fact_order_lines_raw
GROUP BY category
ORDER BY total_orders DESC;

-- 4. CITY-WISE ORDER DISTRIBUTION

SELECT 
    city,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(order_qty) AS total_quantity
FROM fact_order_lines_raw
GROUP BY city
ORDER BY total_orders DESC;

-- 5. CUSTOMER PURCHASE ANALYSIS

SELECT 
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(order_qty) AS total_quantity_purchased
FROM fact_order_lines_raw
GROUP BY customer_name
ORDER BY total_orders DESC
LIMIT 10;

-- 6. MONTHLY SALES TREND

SELECT 
    mmm_yy,
    SUM(order_qty) AS total_orders,
    SUM(delivery_qty) AS total_deliveries
FROM fact_order_lines_raw
GROUP BY mmm_yy
ORDER BY STR_TO_DATE(CONCAT('01-', mmm_yy), '%d-%b-%y');

-- 7. WEEKLY SALES TREND

SELECT 
    week_no,
    SUM(order_qty) AS total_orders,
    SUM(delivery_qty) AS total_deliveries
FROM fact_order_lines_raw
GROUP BY week_no
ORDER BY week_no;

-- 8. CATEGORY CONTRIBUTION TO TOTAL ORDERS

SELECT 
    category,
    SUM(order_qty) AS total_orders,
    ROUND(
        (SUM(order_qty) * 100.0) /
        (SELECT SUM(order_qty) FROM fact_order_lines_raw),
        2
    ) AS contribution_percentage
FROM fact_order_lines_raw
GROUP BY category
ORDER BY contribution_percentage DESC;
