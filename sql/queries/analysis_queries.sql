-- ============================================================
-- E-COMMERCE SALES ANALYSIS - KEY ANALYTICAL QUERIES
-- Author: Chintan D S
-- ============================================================

-- ============================================================
-- Q1: Total Revenue, Orders and Profit Overview
-- ============================================================
SELECT
    COUNT(DISTINCT o.order_id)          AS total_orders,
    COUNT(DISTINCT o.customer_id)       AS unique_customers,
    SUM(oi.total_amount)                AS total_revenue,
    SUM(oi.profit_amount)               AS total_profit,
    ROUND(SUM(oi.profit_amount) /
          SUM(oi.total_amount) * 100,2) AS profit_margin_pct,
    ROUND(AVG(oi.total_amount), 2)      AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Delivered';

-- ============================================================
-- Q2: Monthly Revenue Trend
-- ============================================================
SELECT
    TO_CHAR(o.order_date, 'YYYY-MM')    AS month,
    COUNT(DISTINCT o.order_id)          AS total_orders,
    SUM(oi.total_amount)                AS revenue,
    SUM(oi.profit_amount)               AS profit
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
ORDER BY month;

-- ============================================================
-- Q3: Revenue by Category
-- ============================================================
SELECT
    c.category_name,
    COUNT(DISTINCT o.order_id)          AS total_orders,
    SUM(oi.quantity)                    AS units_sold,
    SUM(oi.total_amount)                AS revenue,
    SUM(oi.profit_amount)               AS profit,
    ROUND(SUM(oi.profit_amount) /
          SUM(oi.total_amount) * 100,2) AS profit_margin_pct
FROM order_items oi
JOIN orders o    ON oi.order_id   = o.order_id
JOIN products p  ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
WHERE o.status = 'Delivered'
GROUP BY c.category_name
ORDER BY revenue DESC;

-- ============================================================
-- Q4: Top 10 Best Selling Products
-- ============================================================
SELECT
    p.product_name,
    c.category_name,
    SUM(oi.quantity)        AS units_sold,
    SUM(oi.total_amount)    AS revenue,
    SUM(oi.profit_amount)   AS profit,
    p.rating
FROM order_items oi
JOIN products p   ON oi.product_id  = p.product_id
JOIN categories c ON p.category_id  = c.category_id
JOIN orders o     ON oi.order_id    = o.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_name, c.category_name, p.rating
ORDER BY units_sold DESC
LIMIT 10;

-- ============================================================
-- Q5: Customer Segmentation by Revenue
-- ============================================================
SELECT
    cu.full_name,
    cu.city,
    cu.state,
    COUNT(DISTINCT o.order_id)      AS total_orders,
    SUM(oi.total_amount)            AS lifetime_value,
    CASE
        WHEN SUM(oi.total_amount) >= 50000 THEN 'Platinum'
        WHEN SUM(oi.total_amount) >= 20000 THEN 'Gold'
        WHEN SUM(oi.total_amount) >= 5000  THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_segment
FROM customers cu
JOIN orders o     ON cu.customer_id = o.customer_id
JOIN order_items oi ON o.order_id   = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY cu.full_name, cu.city, cu.state
ORDER BY lifetime_value DESC;

-- ============================================================
-- Q6: State-wise Sales Performance
-- ============================================================
SELECT
    o.shipping_state,
    COUNT(DISTINCT o.order_id)      AS total_orders,
    COUNT(DISTINCT o.customer_id)   AS unique_customers,
    SUM(oi.total_amount)            AS revenue,
    SUM(oi.profit_amount)           AS profit
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY o.shipping_state
ORDER BY revenue DESC;

-- ============================================================
-- Q7: Payment Method Analysis
-- ============================================================
SELECT
    o.payment_method,
    COUNT(DISTINCT o.order_id)      AS total_orders,
    SUM(oi.total_amount)            AS revenue,
    ROUND(COUNT(DISTINCT o.order_id) * 100.0 /
          SUM(COUNT(DISTINCT o.order_id)) OVER(), 2) AS order_share_pct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.payment_method
ORDER BY total_orders DESC;

-- ============================================================
-- Q8: Order Status Analysis (Returns & Cancellations)
-- ============================================================
SELECT
    status,
    COUNT(*)                        AS total_orders,
    ROUND(COUNT(*) * 100.0 /
          SUM(COUNT(*)) OVER(), 2)  AS percentage
FROM orders
GROUP BY status
ORDER BY total_orders DESC;

-- ============================================================
-- Q9: Gender-wise Buying Behaviour
-- ============================================================
SELECT
    cu.gender,
    COUNT(DISTINCT o.order_id)      AS total_orders,
    SUM(oi.total_amount)            AS revenue,
    ROUND(AVG(oi.total_amount), 2)  AS avg_order_value
FROM customers cu
JOIN orders o      ON cu.customer_id = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY cu.gender;

-- ============================================================
-- Q10: Week-over-Week Revenue Growth
-- ============================================================
WITH weekly_revenue AS (
    SELECT
        DATE_TRUNC('week', o.order_date)    AS week_start,
        SUM(oi.total_amount)                AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status = 'Delivered'
    GROUP BY DATE_TRUNC('week', o.order_date)
)
SELECT
    week_start,
    revenue,
    LAG(revenue) OVER (ORDER BY week_start) AS prev_week_revenue,
    ROUND((revenue - LAG(revenue) OVER (ORDER BY week_start)) /
           NULLIF(LAG(revenue) OVER (ORDER BY week_start), 0) * 100, 2) AS wow_growth_pct
FROM weekly_revenue
ORDER BY week_start;
