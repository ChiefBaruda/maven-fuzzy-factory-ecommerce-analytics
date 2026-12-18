-- Q1: Total Number of Unique Orders
SELECT COUNT(distinct order_id) AS total_unique_orders
FROM robs.orders_mav;

-- Q2: Total Revenue Generated
SELECT ROUND(SUM(price_usd), 2) AS total_revenue_usd
FROM robs.order_items;

-- Q3: Top Five Products Generating the Highest Revenue
SELECT 
    p.product_id,
    p.product_name,
    COUNT(oi.order_item_id) AS units_sold,
    ROUND(SUM(oi.price_usd), 2) AS total_revenue_usd
FROM order_items oi
JOIN products p 
    ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue_usd DESC
LIMIT 5;

-- Q4:  product categories or product types perform best
-- Option A: Inferred Product Type (Bears vs. Other Plush)
SELECT 
    CASE 
        WHEN p.product_name LIKE '%Bear%' THEN 'Bear Plush'
        ELSE 'Other Character Plush (Mr. Fuzzy & Sugar Panda)'
    END AS product_type,
    COUNT(oi.order_item_id) AS items_sold,
    ROUND(SUM(oi.price_usd), 2) AS total_revenue_usd
FROM order_items oi
JOIN products p 
    ON oi.product_id = p.product_id
GROUP BY product_type
ORDER BY total_revenue_usd DESC;

-- Option B: Primary Product vs. Cross-Sell Item Performance
SELECT 
    CASE 
        WHEN is_primary_item = 1 THEN 'Primary Item'
        ELSE 'Cross-Sell / Add-On Item'
    END AS item_role,
    COUNT(order_item_id) AS items_sold,
    ROUND(SUM(price_usd), 2) AS total_revenue_usd
FROM order_items
GROUP BY item_role
ORDER BY total_revenue_usd DESC;

-- Q5: Marketing Sources Generating the Most Website Sessions
SELECT 
    COALESCE(NULLIF(utm_source, ''), 'Direct / Organic (No UTM)') AS marketing_source,
    COUNT(website_session_id) AS total_sessions,
    ROUND(COUNT(website_session_id) * 100.0 / (SELECT COUNT(*) FROM website_sessions), 2) AS share_pct
FROM website_sessions
GROUP BY marketing_source
ORDER BY total_sessions DESC;

-- Q6: Device Type Generating the Most Website Traffic
SELECT 
    device_type,
    COUNT(website_session_id) AS total_sessions,
    ROUND(COUNT(website_session_id) * 100.0 / (SELECT COUNT(*) FROM website_sessions), 2) AS traffic_share_pct
FROM robs.website_sessions
GROUP BY device_type
ORDER BY total_sessions DESC;

-- Q7: Website Session-to-Order Conversion Rate
SELECT 
    COUNT(DISTINCT ws.website_session_id) AS total_sessions,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(COUNT(DISTINCT o.order_id) * 100.0 / COUNT(DISTINCT ws.website_session_id), 2) AS conversion_rate_pct
FROM robs.website_sessions ws
LEFT JOIN orders_mav o 
    ON ws.website_session_id = o.website_session_id;

-- Q8: Total Number and Value of Refunds
SELECT 
    COUNT(DISTINCT order_item_refund_id) AS total_refunds,
    ROUND(SUM(refund_amount_usd), 2) AS total_refund_value_usd
FROM order_item_refunds;

-- Months Recording the Highest and Lowest Revenue
-- All months ranked from highest to lowest revenue
SELECT 
    DATE_FORMAT(created_date, '%Y-%m') AS revenue_month,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(price_usd), 2) AS monthly_revenue_usd
FROM orders_mav
GROUP BY revenue_month
ORDER BY monthly_revenue_usd DESC;

-- Single query returning just the Highest and Lowest revenue months
(SELECT 'Highest Revenue Month' AS category, DATE_FORMAT(created_date, '%Y-%m') AS revenue_month, ROUND(SUM(price_usd), 2) AS monthly_revenue_usd
 FROM orders_mav
 GROUP BY revenue_month
 ORDER BY monthly_revenue_usd DESC
 LIMIT 1)
UNION ALL
(SELECT 'Lowest Revenue Month' AS category, DATE_FORMAT(created_date, '%Y-%m') AS revenue_month, ROUND(SUM(price_usd), 2) AS monthly_revenue_usd
 FROM orders_mav
 GROUP BY revenue_month
 ORDER BY monthly_revenue_usd ASC
 LIMIT 1);
 
 -- Q10:  Average Order Value (AOV)
 SELECT 
    ROUND(AVG(price_usd), 2) AS average_order_value_usd
FROM orders_mav;
