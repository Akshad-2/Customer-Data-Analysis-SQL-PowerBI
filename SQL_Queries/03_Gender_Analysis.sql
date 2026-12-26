USE project_customer_segmentation;
SELECT
    gender,

    COUNT(*) AS total_transactions,

    COUNT(DISTINCT customer_id) AS unique_customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM customer),
        2
    ) AS shopping_percentage,

    SUM(quantity) AS total_products_sold,

    ROUND(
        SUM(quantity * price),
        2
    ) AS total_revenue,

    ROUND(
        SUM(quantity * price) * 100.0 /
        (SELECT SUM(quantity * price) FROM customer),
        2
    ) AS revenue_percentage

FROM customer

GROUP BY gender

ORDER BY total_revenue DESC;



