-- ============================================================
-- AMAZON SALES / INVENTORY OPTIMIZATION PROJECT
-- SQL ANALYSIS
-- ============================================================


-- ============================================================
-- 1. CREATE DATABASE & Import table
-- ============================================================

CREATE DATABASE amazon_sales_analysis;

USE amazon_sales_analysis;

-- ============================================================
-- 3. CHECK TABLE
-- ============================================================

-- DESCRIBE amazon_sales;

-- SELECT *
-- FROM amazon_sales
-- LIMIT 10;


-- ============================================================
-- 4. BASIC DATA QUALITY CHECKS
-- ============================================================

-- Total records

-- SELECT COUNT(*) AS total_records
-- FROM amazon_sales;


-- Unique orders

-- SELECT COUNT(DISTINCT order_id) AS unique_orders
-- FROM amazon_sales;


-- Duplicate order IDs

-- SELECT
--     order_id,
--     COUNT(*) AS occurrences
-- FROM amazon_sales
-- GROUP BY order_id
-- HAVING COUNT(*) > 1;


-- Missing values

-- SELECT
--     SUM(order_id IS NULL) AS missing_order_id,
--     SUM(date IS NULL) AS missing_date,
--     SUM(status IS NULL) AS missing_status,
--     SUM(category IS NULL) AS missing_category,
--     SUM(qty IS NULL) AS missing_quantity,
--     SUM(amount IS NULL) AS missing_amount
-- FROM amazon_sales;


-- ============================================================
-- 5. OVERALL BUSINESS KPIs
-- ============================================================

-- SELECT
--     COUNT(DISTINCT order_id) AS total_orders,
--     COUNT(DISTINCT sku) AS total_products,
--     SUM(qty) AS total_units_sold,
--     SUM(amount) AS total_revenue,
--     ROUND(AVG(amount), 2) AS average_order_value
-- FROM amazon_sales;


-- ============================================================
-- 6. REVENUE BY CATEGORY
-- ============================================================

-- SELECT
--     category,
--     SUM(amount) AS total_revenue
-- FROM amazon_sales
-- GROUP BY category
-- ORDER BY total_revenue DESC;


-- ============================================================
-- 7. CATEGORY PERFORMANCE
-- ============================================================

-- SELECT
--     category,
--     COUNT(DISTINCT order_id) AS orders,
--     SUM(qty) AS units_sold,
--     SUM(amount) AS revenue,
--     ROUND(AVG(amount), 2) AS average_order_value
-- FROM amazon_sales
-- GROUP BY category
-- ORDER BY revenue DESC;


-- ============================================================
-- 8. PRODUCT PERFORMANCE
-- ============================================================

-- SELECT
--     sku,
--     category,
--     COUNT(DISTINCT order_id) AS orders,
--     SUM(qty) AS units_sold,
--     SUM(amount) AS revenue
-- FROM amazon_sales
-- GROUP BY sku, category
-- ORDER BY revenue DESC;


-- ============================================================
-- 9. TOP 10 PRODUCTS
-- ============================================================

-- SELECT
--     sku,
--     category,
--     SUM(qty) AS units_sold,
--     SUM(amount) AS revenue
-- FROM amazon_sales
-- GROUP BY sku, category
-- ORDER BY revenue DESC
-- LIMIT 10;


-- ============================================================
-- 10. LOW-PERFORMING PRODUCTS
-- ============================================================

-- SELECT
--     sku,
--     category,
--     SUM(qty) AS units_sold,
--     SUM(amount) AS revenue
-- FROM amazon_sales
-- GROUP BY sku, category
-- ORDER BY revenue ASC
-- LIMIT 10;


-- ============================================================
-- 11. MONTHLY SALES TREND
-- ============================================================

-- SELECT
--     year,
--     month,
--     month_name,
--     SUM(qty) AS units_sold,
--     SUM(amount) AS revenue,
--     COUNT(DISTINCT order_id) AS orders
-- FROM amazon_sales
-- GROUP BY
--     year,
--     month,
--     month_name
-- ORDER BY
--     year,
--     month;


-- ============================================================
-- 12. BEST SALES MONTH
-- ============================================================

-- SELECT
--     year,
--     month,
--     month_name,
--     SUM(amount) AS revenue
-- FROM amazon_sales
-- GROUP BY
--     year,
--     month,
--     month_name
-- ORDER BY revenue DESC
-- LIMIT 1;


-- ============================================================
-- 13. ORDER STATUS ANALYSIS
-- ============================================================

-- SELECT
--     status,
--     COUNT(DISTINCT order_id) AS orders,
--     SUM(qty) AS units,
--     SUM(amount) AS revenue
-- FROM amazon_sales
-- GROUP BY status
-- ORDER BY orders DESC;


-- ============================================================
-- 14. CANCELLED ORDER ANALYSIS
-- ============================================================

-- SELECT
--     COUNT(DISTINCT order_id) AS cancelled_orders
-- FROM amazon_sales
-- WHERE LOWER(status) LIKE '%cancel%';


-- Cancellation percentage

-- SELECT
--     ROUND(
--         COUNT(DISTINCT CASE
--             WHEN LOWER(status) LIKE '%cancel%'
--             THEN order_id
--         END)
--         * 100.0
--         / COUNT(DISTINCT order_id),
--         2
--     ) AS cancellation_percentage
-- FROM amazon_sales;


-- ============================================================
-- 15. FULFILMENT PERFORMANCE
-- ============================================================

-- SELECT
--     fulfilment,
--     COUNT(DISTINCT order_id) AS orders,
--     SUM(qty) AS units_sold,
--     SUM(amount) AS revenue
-- FROM amazon_sales
-- GROUP BY fulfilment
-- ORDER BY revenue DESC;


-- ============================================================
-- 16. SALES CHANNEL PERFORMANCE
-- ============================================================

-- SELECT
--     sales_channel,
--     COUNT(DISTINCT order_id) AS orders,
--     SUM(qty) AS units_sold,
--     SUM(amount) AS revenue
-- FROM amazon_sales
-- GROUP BY sales_channel
-- ORDER BY revenue DESC;


-- ============================================================
-- 17. STATE-WISE PERFORMANCE
-- ============================================================

-- SELECT
--     ship_state,
--     COUNT(DISTINCT order_id) AS orders,
--     SUM(qty) AS units_sold,
--     SUM(amount) AS revenue
-- FROM amazon_sales
-- GROUP BY ship_state
-- ORDER BY revenue DESC;


-- ============================================================
-- 18. TOP 10 STATES
-- ============================================================

-- SELECT
--     ship_state,
--     SUM(amount) AS revenue
-- FROM amazon_sales
-- GROUP BY ship_state
-- ORDER BY revenue DESC
-- LIMIT 10;


-- ============================================================
-- 19. ABOVE-AVERAGE ORDERS
-- ============================================================

-- SELECT
--     order_id,
--     sku,
--     category,
--     amount
-- FROM amazon_sales
-- WHERE amount >
-- (
--     SELECT AVG(amount)
--     FROM amazon_sales
-- )
-- ORDER BY amount DESC;


-- ============================================================
-- 20. CATEGORY RANKING USING CTE + WINDOW FUNCTION
-- ============================================================

-- WITH category_sales AS
-- (
--     SELECT
--         category,
--         SUM(amount) AS revenue
--     FROM amazon_sales
--     GROUP BY category
-- )

-- SELECT
--     category,
--     revenue,
--     RANK() OVER (
--         ORDER BY revenue DESC
--     ) AS revenue_rank
-- FROM category_sales;


-- ============================================================
-- 21. PRODUCT RANKING
-- ============================================================

-- WITH product_sales AS
-- (
--     SELECT
--         sku,
--         category,
--         SUM(amount) AS revenue
--     FROM amazon_sales
--     GROUP BY sku, category
-- )

-- SELECT
--     sku,
--     category,
--     revenue,
--     RANK() OVER (
--         ORDER BY revenue DESC
--     ) AS product_rank
-- FROM product_sales
-- ORDER BY product_rank;


-- ============================================================
-- 22. MONTH-OVER-MONTH SALES GROWTH
-- ============================================================

-- WITH monthly_sales AS
-- (
--     SELECT
--         year,
--         month,
--         SUM(amount) AS revenue
--     FROM amazon_sales
--     GROUP BY year, month
-- ),

-- sales_with_previous_month AS
-- (
--     SELECT
--         year,
--         month,
--         revenue,

--         LAG(revenue) OVER (
--             ORDER BY year, month
--         ) AS previous_month_revenue

--     FROM monthly_sales
-- )

-- SELECT
--     year,
--     month,
--     revenue,
--     previous_month_revenue,

--     ROUND(
--         (
--             (revenue - previous_month_revenue)
--             / NULLIF(previous_month_revenue, 0)
--         ) * 100,
--         2
--     ) AS month_over_month_growth_percentage

-- FROM sales_with_previous_month

-- ORDER BY year, month;


-- ============================================================
-- 23. RUNNING REVENUE
-- ============================================================

-- WITH monthly_sales AS
-- (
--     SELECT
--         year,
--         month,
--         SUM(amount) AS revenue
--     FROM amazon_sales
--     GROUP BY year, month
-- )

-- SELECT
--     year,
--     month,
--     revenue,

--     SUM(revenue) OVER (
--         ORDER BY year, month
--     ) AS cumulative_revenue

-- FROM monthly_sales

-- ORDER BY year, month;


-- ============================================================
-- 24. CATEGORY + FULFILMENT ANALYSIS
-- ============================================================

-- SELECT
--     category,
--     fulfilment,
--     COUNT(DISTINCT order_id) AS orders,
--     SUM(qty) AS units_sold,
--     SUM(amount) AS revenue
-- FROM amazon_sales
-- GROUP BY
--     category,
--     fulfilment
-- ORDER BY
--     category,
--     revenue DESC;


-- ============================================================
-- 25. FINAL PROJECT KPI SUMMARY
-- ============================================================

-- SELECT
--     COUNT(DISTINCT order_id) AS total_orders,
--     COUNT(DISTINCT sku) AS total_products,
--     SUM(qty) AS total_units_sold,
--     ROUND(SUM(amount), 2) AS total_revenue,
--     ROUND(AVG(amount), 2) AS average_order_value
-- FROM amazon_sales;