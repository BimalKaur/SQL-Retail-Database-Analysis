-- =====================================================================
-- Retail Database Analysis — Query Set
-- Run against retail_database.db (SQLite) or an equivalent schema
-- =====================================================================

-- 1. Total revenue and order count (Completed & Shipped orders only)
SELECT
    COUNT(DISTINCT o.order_id)                         AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2)         AS total_revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status IN ('Completed', 'Shipped');

-- 2. Revenue by product category
SELECT
    c.category_name,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue,
    SUM(oi.quantity)                           AS units_sold
FROM order_items oi
JOIN orders o      ON o.order_id = oi.order_id
JOIN products p    ON p.product_id = oi.product_id
JOIN categories c  ON c.category_id = p.category_id
WHERE o.status IN ('Completed', 'Shipped')
GROUP BY c.category_name
ORDER BY revenue DESC;

-- 3. Top 10 best-selling products by revenue
SELECT
    p.product_name,
    SUM(oi.quantity)                           AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM order_items oi
JOIN orders o    ON o.order_id = oi.order_id
JOIN products p  ON p.product_id = oi.product_id
WHERE o.status IN ('Completed', 'Shipped')
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 10;

-- 4. Monthly revenue trend
SELECT
    strftime('%Y-%m', o.order_date)            AS month,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status IN ('Completed', 'Shipped')
GROUP BY month
ORDER BY month;

-- 5. Top 10 customers by lifetime spend (RFM-style "Monetary" view)
SELECT
    cu.customer_id,
    cu.first_name || ' ' || cu.last_name       AS customer_name,
    cu.city,
    COUNT(DISTINCT o.order_id)                 AS order_count,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS lifetime_spend
FROM customers cu
JOIN orders o       ON o.customer_id = cu.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status IN ('Completed', 'Shipped')
GROUP BY cu.customer_id
ORDER BY lifetime_spend DESC
LIMIT 10;

-- 6. Order status breakdown (cancellation / return rate)
SELECT
    status,
    COUNT(*)                                                    AS order_count,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM orders), 1)  AS pct_of_orders
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- 7. Average order value (AOV) by city
SELECT
    cu.city,
    ROUND(AVG(order_totals.order_value), 2) AS avg_order_value
FROM customers cu
JOIN (
    SELECT o.order_id, o.customer_id, SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status IN ('Completed', 'Shipped')
    GROUP BY o.order_id
) order_totals ON order_totals.customer_id = cu.customer_id
GROUP BY cu.city
ORDER BY avg_order_value DESC;

-- 8. Customers with no completed orders in the last 90 days ("at risk" segment)
-- (Uses a fixed reference date matching the dataset's date range for reproducibility)
SELECT
    cu.customer_id,
    cu.first_name || ' ' || cu.last_name AS customer_name,
    MAX(o.order_date)                    AS last_order_date
FROM customers cu
LEFT JOIN orders o ON o.customer_id = cu.customer_id AND o.status IN ('Completed','Shipped')
GROUP BY cu.customer_id
HAVING last_order_date IS NULL OR last_order_date < date('2024-06-30', '-90 days')
ORDER BY last_order_date;

-- 9. Products never ordered (dead stock check)
SELECT p.product_name, p.unit_price
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.product_id
WHERE oi.product_id IS NULL;

-- 10. Category revenue contribution (% of total)
SELECT
    c.category_name,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS category_revenue,
    ROUND(100.0 * SUM(oi.quantity * oi.unit_price) /
        (SELECT SUM(oi2.quantity * oi2.unit_price)
         FROM order_items oi2
         JOIN orders o2 ON o2.order_id = oi2.order_id
         WHERE o2.status IN ('Completed','Shipped')), 1) AS pct_of_total_revenue
FROM order_items oi
JOIN orders o     ON o.order_id = oi.order_id
JOIN products p   ON p.product_id = oi.product_id
JOIN categories c ON c.category_id = p.category_id
WHERE o.status IN ('Completed', 'Shipped')
GROUP BY c.category_name
ORDER BY category_revenue DESC;
