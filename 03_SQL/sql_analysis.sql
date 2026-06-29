-- =====================================================
-- PROJECT: AMAZON SALES ANALYTICS
-- TOOL: PostgreSQL + SQL
-- AUTHOR: Akshay
-- PURPOSE: Business Insights using SQL Analysis
-- =====================================================


-- =====================================================
-- 1. OVERALL BUSINESS SUMMARY
-- Purpose: Overall business performance
-- =====================================================

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales),2) AS total_sales,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(AVG(discount),4) AS avg_discount
FROM superstore;


-- =====================================================
-- 2. SAMPLE DATA CHECK
-- Purpose: Verify imported dataset
-- =====================================================

SELECT * 
FROM superstore
LIMIT 10;


-- =====================================================
-- 3. SALES BY CATEGORY
-- Purpose: Highest revenue category
-- =====================================================

SELECT
    category,
    ROUND(SUM(sales),2) AS sales
FROM superstore
GROUP BY category
ORDER BY sales DESC;


-- =====================================================
-- 4. SALES & PROFIT BY REGION
-- Purpose: Regional performance comparison
-- =====================================================

SELECT
    region,
    ROUND(SUM(sales),2) AS sales,
    ROUND(SUM(profit),2) AS profit
FROM superstore
GROUP BY region
ORDER BY sales DESC;


-- =====================================================
-- 5. PROFIT MARGIN BY REGION
-- Purpose: Most efficient region
-- =====================================================

SELECT
    region,
    ROUND(SUM(sales),2) AS sales,
    ROUND(SUM(profit),2) AS profit,
    ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin
FROM superstore
GROUP BY region
ORDER BY profit_margin DESC;


-- =====================================================
-- 6. TOP 10 MOST PROFITABLE PRODUCTS
-- Purpose: Best performing products
-- =====================================================

SELECT
    product_name,
    ROUND(SUM(sales),2) AS sales,
    ROUND(SUM(profit),2) AS profit
FROM superstore
GROUP BY product_name
ORDER BY profit DESC
LIMIT 10;


-- =====================================================
-- 7. TOP 10 LOSS MAKING PRODUCTS
-- Purpose: Worst performing products
-- =====================================================

SELECT
    product_name,
    ROUND(SUM(sales),2) AS sales,
    ROUND(SUM(profit),2) AS profit
FROM superstore
GROUP BY product_name
ORDER BY profit ASC
LIMIT 10;


-- =====================================================
-- 8. CATEGORY VS DISCOUNT ANALYSIS
-- Purpose: Impact of discount on profit
-- =====================================================

SELECT
    category,
    ROUND(AVG(discount),4) AS avg_discount,
    ROUND(SUM(profit),2) AS profit
FROM superstore
GROUP BY category
ORDER BY avg_discount DESC;


-- =====================================================
-- 9. SUB CATEGORY PROFIT ANALYSIS
-- Purpose: Best performing sub-categories
-- =====================================================

SELECT
    sub_category,
    ROUND(SUM(sales),2) AS sales,
    ROUND(SUM(profit),2) AS profit
FROM superstore
GROUP BY sub_category
ORDER BY profit DESC
LIMIT 10;


-- =====================================================
-- 10. LOSS MAKING SUB CATEGORIES
-- Purpose: Find problematic business segments
-- =====================================================

SELECT
    sub_category,
    ROUND(SUM(sales),2) AS sales,
    ROUND(SUM(profit),2) AS profit
FROM superstore
GROUP BY sub_category
ORDER BY profit ASC
LIMIT 10;


-- =====================================================
-- 11. SUB CATEGORY DISCOUNT IMPACT
-- Purpose: Check discount causing losses
-- =====================================================

SELECT
    sub_category,
    ROUND(AVG(discount),4) AS avg_discount,
    ROUND(SUM(profit),2) AS profit
FROM superstore
GROUP BY sub_category
ORDER BY avg_discount DESC;


-- =====================================================
-- 12. TABLES PRODUCT LOSS ANALYSIS
-- Purpose: Why Tables category losing money
-- =====================================================

SELECT
    region,
    ROUND(SUM(sales),2) AS sales,
    ROUND(SUM(profit),2) AS profit
FROM superstore
WHERE sub_category = 'Tables'
GROUP BY region
ORDER BY profit ASC;