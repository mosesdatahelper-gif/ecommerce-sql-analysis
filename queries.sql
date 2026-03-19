-- Ecommerce Sales Analysis

-- 1. Total Revenue
SELECT SUM(revenue) AS total_revenue
FROM orders;

-- 2. Revenue by Product
SELECT 
    product,
    SUM(revenue) AS total_sales
FROM orders
GROUP BY product
ORDER BY total_sales DESC;

-- 3. Top Customers
SELECT 
    customer_id,
    SUM(revenue) AS total_revenue
FROM orders
GROUP BY customer_id
ORDER BY total_revenue DESC;

-- 4. Monthly Revenue
SELECT 
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(revenue) AS total_revenue
FROM orders
GROUP BY month
ORDER BY month;

-- 5. Running Total Revenue
SELECT 
    order_date,
    revenue,
    SUM(revenue) OVER (ORDER BY order_date) AS running_total
FROM orders;

-- 6. Customer Segmentation
SELECT
    customer_id,
    SUM(revenue) AS total_revenue,
    CASE
        WHEN SUM(revenue) >= 2000 THEN 'High Value'
        WHEN SUM(revenue) >= 1000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM orders
GROUP BY customer_id;
