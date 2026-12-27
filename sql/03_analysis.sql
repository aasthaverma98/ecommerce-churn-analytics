-- A. Monthly Revenue & MoM Growth %
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', co.order_purchase_timestamp)::date AS month,
        ROUND(SUM(p.payment_value), 2) AS total_revenue,
        COUNT(DISTINCT co.order_id) AS total_orders
    FROM clean_orders co
    JOIN payments p ON co.order_id = p.order_id
    GROUP BY 1
)
SELECT
    month,
    total_revenue,
    total_orders,
    LAG(total_revenue) OVER (ORDER BY month) AS prev_month_revenue,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY month)) * 100.0 /
        NULLIF(LAG(total_revenue) OVER (ORDER BY month), 0),
    2) AS mom_growth_pct
FROM monthly_sales
ORDER BY month;

-- B. Repeat vs One-Time Buyers
WITH customer_orders AS (
    SELECT
        customer_unique_id,
        COUNT(order_id) AS order_count
    FROM clean_orders
    GROUP BY customer_unique_id
)
SELECT
    CASE WHEN order_count = 1 THEN 'One-Time Buyer' ELSE 'Repeat Buyer' END AS customer_type,
    COUNT(*) AS customer_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM customer_orders
GROUP BY 1;

-- C. Churn Identification (90+ Days Inactive)
WITH max_date AS (
    SELECT MAX(order_purchase_timestamp) AS latest_date FROM clean_orders
),
last_order AS (
    SELECT
        customer_unique_id,
        MAX(order_purchase_timestamp) AS last_purchase_date
    FROM clean_orders
    GROUP BY customer_unique_id
)
SELECT
    CASE
        WHEN EXTRACT(DAY FROM ((SELECT latest_date FROM max_date) - last_purchase_date)) > 90
        THEN 'Churned'
        ELSE 'Active'
    END AS status,
    COUNT(*) AS customers
FROM last_order
GROUP BY 1;
