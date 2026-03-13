-- ============================================================
-- E-COMMERCE SALES ANALYSIS - VIEWS
-- Author: Chintan D S
-- ============================================================

-- View 1: Complete Order Details
CREATE OR REPLACE VIEW vw_order_details AS
SELECT
    o.order_id,
    o.order_date,
    o.status,
    o.payment_method,
    cu.full_name        AS customer_name,
    cu.city,
    cu.state,
    cu.gender,
    p.product_name,
    c.category_name,
    p.brand,
    oi.quantity,
    oi.unit_price,
    oi.discount_pct,
    oi.total_amount,
    oi.profit_amount
FROM orders o
JOIN customers cu   ON o.customer_id  = cu.customer_id
JOIN order_items oi ON o.order_id     = oi.order_id
JOIN products p     ON oi.product_id  = p.product_id
JOIN categories c   ON p.category_id  = c.category_id;

-- View 2: Monthly KPI Summary
CREATE OR REPLACE VIEW vw_monthly_kpi AS
SELECT
    TO_CHAR(o.order_date, 'YYYY-MM')    AS month,
    COUNT(DISTINCT o.order_id)          AS orders,
    COUNT(DISTINCT o.customer_id)       AS customers,
    SUM(oi.total_amount)                AS revenue,
    SUM(oi.profit_amount)               AS profit,
    ROUND(AVG(oi.total_amount), 2)      AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM');

-- View 3: Product Performance
CREATE OR REPLACE VIEW vw_product_performance AS
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.brand,
    p.rating,
    COALESCE(SUM(oi.quantity), 0)       AS units_sold,
    COALESCE(SUM(oi.total_amount), 0)   AS revenue,
    COALESCE(SUM(oi.profit_amount), 0)  AS profit
FROM products p
LEFT JOIN categories c   ON p.category_id  = c.category_id
LEFT JOIN order_items oi ON p.product_id   = oi.product_id
LEFT JOIN orders o       ON oi.order_id    = o.order_id
    AND o.status = 'Delivered'
GROUP BY p.product_id, p.product_name, c.category_name, p.brand, p.rating;
