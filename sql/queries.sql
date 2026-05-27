-- ==============================================================
-- E-Commerce Sales Analytics — SQL Queries
-- Dataset : Indian E-Commerce Transactions 2022–2023
-- Tool    : SQLite (compatible with PostgreSQL with minor edits)
-- Author  : [Your Name]
-- ==============================================================
-- Setup: import the 5 CSV files from data/raw/ into your SQL
-- tool as tables: orders, order_items, customers, products, sellers
-- ==============================================================


-- ==============================================================
-- SECTION 1 — BASIC KPIs
-- ==============================================================

-- Q1. Core business metrics (delivered orders only)
SELECT
    COUNT(DISTINCT order_id)                AS total_orders,
    COUNT(DISTINCT customer_id)             AS unique_customers,
    ROUND(SUM(order_total), 2)              AS total_revenue,
    ROUND(AVG(order_total), 2)              AS avg_order_value,
    ROUND(MIN(order_total), 2)              AS min_order,
    ROUND(MAX(order_total), 2)              AS max_order
FROM orders
WHERE order_status = 'Delivered';


-- Q2. Order count by status (shows fulfilment health)
SELECT
    order_status,
    COUNT(*)                                AS order_count,
    ROUND(COUNT(*)*100.0 / SUM(COUNT(*)) OVER(), 2) AS pct_total
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;


-- Q3. Revenue and orders by year (YoY comparison)
SELECT
    order_year,
    COUNT(order_id)                         AS orders,
    ROUND(SUM(order_total), 2)              AS revenue,
    ROUND(AVG(order_total), 2)              AS aov
FROM orders
WHERE order_status = 'Delivered'
GROUP BY order_year
ORDER BY order_year;


-- Q4. Average Order Value by payment method
SELECT
    payment_method,
    COUNT(order_id)                         AS orders,
    ROUND(SUM(order_total), 2)              AS revenue,
    ROUND(AVG(order_total), 2)              AS avg_order_value,
    ROUND(COUNT(order_id)*100.0 / SUM(COUNT(order_id)) OVER(), 1) AS order_share_pct
FROM orders
WHERE order_status = 'Delivered'
GROUP BY payment_method
ORDER BY orders DESC;


-- ==============================================================
-- SECTION 2 — INTERMEDIATE ANALYSIS
-- ==============================================================

-- Q5. Monthly revenue trend with running total
SELECT
    order_yearmonth,
    COUNT(order_id)                         AS orders,
    ROUND(SUM(order_total), 2)              AS revenue,
    ROUND(AVG(order_total), 2)              AS aov,
    ROUND(SUM(SUM(order_total)) OVER (ORDER BY order_yearmonth), 2) AS cumulative_revenue
FROM orders
WHERE order_status = 'Delivered'
GROUP BY order_yearmonth
ORDER BY order_yearmonth;


-- Q6. Quarterly revenue (year-over-year comparison)
SELECT
    order_year,
    order_quarter,
    COUNT(order_id)                         AS orders,
    ROUND(SUM(order_total), 2)              AS revenue,
    ROUND(AVG(order_total), 2)              AS aov
FROM orders
WHERE order_status = 'Delivered'
GROUP BY order_year, order_quarter
ORDER BY order_year, order_quarter;


-- Q7. Revenue by product category (with % share)
SELECT
    i.category,
    COUNT(DISTINCT i.order_id)              AS orders,
    SUM(i.quantity)                         AS units_sold,
    ROUND(SUM(i.line_total), 2)             AS revenue,
    ROUND(AVG(i.unit_price), 2)             AS avg_unit_price,
    ROUND(AVG(i.discount_pct), 1)           AS avg_discount_pct,
    ROUND(SUM(i.line_total)*100.0 /
          SUM(SUM(i.line_total)) OVER (), 2) AS revenue_pct
FROM order_items i
JOIN orders o ON i.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY i.category
ORDER BY revenue DESC;


-- Q8. Top 15 products by revenue
SELECT
    i.product_id,
    i.product_name,
    i.category,
    SUM(i.quantity)                         AS units_sold,
    ROUND(SUM(i.line_total), 2)             AS revenue,
    ROUND(AVG(i.discount_pct), 1)           AS avg_discount_pct
FROM order_items i
JOIN orders o ON i.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY i.product_id, i.product_name, i.category
ORDER BY revenue DESC
LIMIT 15;


-- Q9. Revenue by state (with unique customers and AOV)
SELECT
    c.customer_state                        AS state,
    COUNT(DISTINCT o.order_id)              AS orders,
    COUNT(DISTINCT o.customer_id)           AS customers,
    ROUND(SUM(o.order_total), 2)            AS revenue,
    ROUND(AVG(o.order_total), 2)            AS aov,
    ROUND(AVG(o.review_score), 2)           AS avg_review_score
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY state
ORDER BY revenue DESC;


-- Q10. Top 10 sellers by revenue
SELECT
    s.seller_id,
    s.seller_name,
    s.seller_state,
    COUNT(DISTINCT o.order_id)              AS orders,
    ROUND(SUM(o.order_total), 2)            AS revenue,
    ROUND(AVG(o.review_score), 2)           AS avg_review_score
FROM orders o
JOIN sellers s ON o.seller_id = s.seller_id
WHERE o.order_status = 'Delivered'
GROUP BY s.seller_id, s.seller_name, s.seller_state
ORDER BY revenue DESC
LIMIT 10;


-- Q11. Average review score by delivery speed bucket
SELECT
    CASE
        WHEN delivery_days <= 3  THEN '≤3 days (Fast)'
        WHEN delivery_days <= 5  THEN '4–5 days'
        WHEN delivery_days <= 7  THEN '6–7 days'
        WHEN delivery_days <= 10 THEN '8–10 days'
        ELSE '10+ days (Slow)'
    END                                     AS delivery_bucket,
    COUNT(order_id)                         AS orders,
    ROUND(AVG(review_score), 2)             AS avg_review_score,
    ROUND(AVG(delivery_days), 1)            AS avg_delivery_days
FROM orders
WHERE order_status = 'Delivered'
  AND delivery_days IS NOT NULL
  AND review_score  IS NOT NULL
GROUP BY delivery_bucket
ORDER BY avg_delivery_days;


-- Q12. Orders by day of week
SELECT
    order_weekday,
    COUNT(order_id)                         AS total_orders,
    ROUND(AVG(order_total), 2)              AS avg_order_value
FROM orders
WHERE order_status = 'Delivered'
GROUP BY order_weekday
ORDER BY
    CASE order_weekday
        WHEN 'Monday'    THEN 1 WHEN 'Tuesday'  THEN 2
        WHEN 'Wednesday' THEN 3 WHEN 'Thursday' THEN 4
        WHEN 'Friday'    THEN 5 WHEN 'Saturday' THEN 6
        WHEN 'Sunday'    THEN 7
    END;


-- ==============================================================
-- SECTION 3 — ADVANCED ANALYSIS
-- ==============================================================

-- Q13. Repeat Purchase Rate
WITH cust_orders AS (
    SELECT
        customer_id,
        COUNT(order_id) AS order_count
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)
SELECT
    COUNT(*)                                                            AS total_customers,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)                  AS repeat_customers,
    ROUND(
        SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)*100.0/COUNT(*), 2
    )                                                                   AS repeat_rate_pct,
    ROUND(AVG(order_count), 2)                                         AS avg_orders_per_customer
FROM cust_orders;


-- Q14. Top 10 customers by lifetime value
WITH clv AS (
    SELECT
        o.customer_id,
        c.customer_name,
        c.customer_state,
        c.age_group,
        COUNT(o.order_id)            AS total_orders,
        ROUND(SUM(o.order_total), 2) AS lifetime_value,
        ROUND(AVG(o.order_total), 2) AS avg_order_value,
        MIN(o.order_date)            AS first_purchase,
        MAX(o.order_date)            AS last_purchase
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.customer_id, c.customer_name, c.customer_state, c.age_group
)
SELECT * FROM clv
ORDER BY lifetime_value DESC
LIMIT 10;


-- Q15. Month-over-month revenue growth
WITH monthly AS (
    SELECT
        order_yearmonth,
        ROUND(SUM(order_total), 2) AS revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY order_yearmonth
)
SELECT
    order_yearmonth,
    revenue,
    LAG(revenue) OVER (ORDER BY order_yearmonth)             AS prev_month_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY order_yearmonth))
        * 100.0 / LAG(revenue) OVER (ORDER BY order_yearmonth), 2
    )                                                        AS mom_growth_pct
FROM monthly
ORDER BY order_yearmonth;


-- Q16. RFM raw values per customer
WITH rfm_base AS (
    SELECT
        customer_id,
        MAX(order_date)               AS last_purchase,
        COUNT(order_id)               AS frequency,
        ROUND(SUM(order_total), 2)    AS monetary
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
)
SELECT
    r.customer_id,
    c.customer_name,
    c.customer_state,
    ROUND(JULIANDAY('2024-01-01') - JULIANDAY(r.last_purchase)) AS recency_days,
    r.frequency,
    r.monetary
FROM rfm_base r
JOIN customers c ON r.customer_id = c.customer_id
ORDER BY r.monetary DESC
LIMIT 20;


-- Q17. Revenue contribution by age group
SELECT
    c.age_group,
    COUNT(DISTINCT o.customer_id)     AS customers,
    COUNT(o.order_id)                 AS orders,
    ROUND(SUM(o.order_total), 2)      AS revenue,
    ROUND(AVG(o.order_total), 2)      AS aov,
    ROUND(SUM(o.order_total)*100.0 /
          SUM(SUM(o.order_total)) OVER(), 2) AS revenue_pct
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.age_group
ORDER BY revenue DESC;


-- Q18. Category revenue — month over month (pivot-style for top 3 categories)
SELECT
    order_yearmonth,
    ROUND(SUM(CASE WHEN i.category='Electronics'   THEN i.line_total ELSE 0 END), 2) AS Electronics,
    ROUND(SUM(CASE WHEN i.category='Fashion'       THEN i.line_total ELSE 0 END), 2) AS Fashion,
    ROUND(SUM(CASE WHEN i.category='Furniture'     THEN i.line_total ELSE 0 END), 2) AS Furniture,
    ROUND(SUM(i.line_total), 2)                                                       AS total
FROM order_items i
JOIN orders o ON i.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY order_yearmonth
ORDER BY order_yearmonth;


-- Q19. Pareto analysis — cumulative revenue by product
WITH prod_rev AS (
    SELECT
        i.product_id,
        i.product_name,
        i.category,
        ROUND(SUM(i.line_total), 2) AS revenue
    FROM order_items i
    JOIN orders o ON i.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY i.product_id, i.product_name, i.category
),
ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (ORDER BY revenue DESC) AS rnk,
           ROUND(SUM(revenue) OVER (ORDER BY revenue DESC), 2) AS cumulative_rev,
           ROUND(SUM(revenue) OVER (ORDER BY revenue DESC)*100.0 /
                 SUM(revenue) OVER (), 2)                       AS cumulative_pct
    FROM prod_rev
)
SELECT rnk, product_name, category, revenue, cumulative_pct
FROM ranked
WHERE rnk <= 20;


-- Q20. Customer segments — manual RFM bucketing in SQL
WITH rfm_raw AS (
    SELECT
        customer_id,
        ROUND(JULIANDAY('2024-01-01') - JULIANDAY(MAX(order_date))) AS recency,
        COUNT(order_id)                  AS frequency,
        ROUND(SUM(order_total), 2)       AS monetary
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
),
scored AS (
    SELECT *,
        CASE WHEN recency  <= 60  THEN 5
             WHEN recency  <= 120 THEN 4
             WHEN recency  <= 200 THEN 3
             WHEN recency  <= 300 THEN 2
             ELSE 1 END AS r_score,
        CASE WHEN frequency >= 6 THEN 5
             WHEN frequency >= 4 THEN 4
             WHEN frequency >= 3 THEN 3
             WHEN frequency >= 2 THEN 2
             ELSE 1 END AS f_score,
        CASE WHEN monetary >= 80000 THEN 5
             WHEN monetary >= 50000 THEN 4
             WHEN monetary >= 25000 THEN 3
             WHEN monetary >= 10000 THEN 2
             ELSE 1 END AS m_score
    FROM rfm_raw
)
SELECT
    CASE
        WHEN r_score>=4 AND f_score>=4                  THEN 'Champions'
        WHEN r_score>=3 AND f_score>=3                  THEN 'Loyal Customers'
        WHEN r_score>=4 AND f_score<=2                  THEN 'Potential Loyalists'
        WHEN r_score>=3 AND f_score<=2                  THEN 'Promising'
        WHEN r_score<=2 AND f_score>=3                  THEN 'At Risk'
        WHEN r_score<=2 AND f_score<=2 AND m_score>=3   THEN 'Cannot Lose Them'
        ELSE 'Lost Customers'
    END                              AS segment,
    COUNT(*)                         AS customers,
    ROUND(AVG(recency), 1)           AS avg_recency_days,
    ROUND(AVG(frequency), 2)         AS avg_orders,
    ROUND(AVG(monetary), 2)          AS avg_spend
FROM scored
GROUP BY segment
ORDER BY avg_spend DESC;


-- Q21. Underperforming categories (low revenue + low review score)
SELECT
    i.category,
    COUNT(DISTINCT i.order_id)        AS orders,
    ROUND(SUM(i.line_total), 2)       AS revenue,
    ROUND(AVG(i.discount_pct), 1)     AS avg_discount,
    ROUND(AVG(o.review_score), 2)     AS avg_review_score
FROM order_items i
JOIN orders o ON i.order_id = o.order_id
WHERE o.order_status = 'Delivered'
  AND o.review_score IS NOT NULL
GROUP BY i.category
ORDER BY avg_review_score ASC, revenue ASC;


-- Q22. Cancellation + return rate by category
SELECT
    i.category,
    COUNT(CASE WHEN o.order_status='Delivered'  THEN 1 END) AS delivered,
    COUNT(CASE WHEN o.order_status='Cancelled'  THEN 1 END) AS cancelled,
    COUNT(CASE WHEN o.order_status='Returned'   THEN 1 END) AS returned,
    ROUND(COUNT(CASE WHEN o.order_status='Cancelled' THEN 1 END)*100.0
          / COUNT(*), 2)                                     AS cancel_rate_pct,
    ROUND(COUNT(CASE WHEN o.order_status='Returned'  THEN 1 END)*100.0
          / COUNT(*), 2)                                     AS return_rate_pct
FROM order_items i
JOIN orders o ON i.order_id = o.order_id
GROUP BY i.category
ORDER BY cancel_rate_pct DESC;
