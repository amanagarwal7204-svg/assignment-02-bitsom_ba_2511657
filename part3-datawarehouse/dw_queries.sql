-- ============================================
-- DATA WAREHOUSE ANALYTICAL QUERIES
-- ============================================


-- Q1: Total sales revenue by product category for each month

SELECT 
d.month_name,
p.category,
SUM(f.revenue) AS total_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_id = d.date_id
JOIN dim_product p ON f.product_id = p.product_id
GROUP BY d.month_name, p.category
ORDER BY d.month_name;



-- Q2: Top 2 performing stores by total revenue

SELECT 
s.store_name,
SUM(f.revenue) AS total_revenue
FROM fact_sales f
JOIN dim_store s ON f.store_id = s.store_id
GROUP BY s.store_name
ORDER BY total_revenue DESC
LIMIT 2;



-- Q3: Month-over-month sales trend across all stores

SELECT 
d.month_name,
SUM(f.revenue) AS monthly_sales
FROM fact_sales f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.month_name
ORDER BY d.month;
