WITH monthly_sales AS (
    SELECT
        SUBSTR(o.order_purchase_timestamp, 1, 7) AS order_month,
        COUNT(DISTINCT o.order_id) AS order_count,
        ROUND(SUM(oi.price), 2) AS total_sales
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY 1
)
SELECT
    order_month,
    order_count,
    total_sales,
    LAG(total_sales) OVER (ORDER BY order_month) AS prev_month_sales,
    ROUND(
        (total_sales - LAG(total_sales) OVER (ORDER BY order_month)) * 100.0
        / LAG(total_sales) OVER (ORDER BY order_month),
        2
    ) AS mom_growth_pct
FROM monthly_sales
ORDER BY order_month;