USE project_customer_segmentation;
SELECT
    shopping_mall,

    COUNT(*) AS total_transactions,

    COUNT(DISTINCT customer_id) AS unique_customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM customer),
        2
    ) AS transaction_percentage,

    SUM(quantity) AS total_products_sold,

    ROUND(
        SUM(quantity * price),
        2
    ) AS total_revenue,

    ROUND(
        SUM(quantity * price) * 100.0 /
        (SELECT SUM(quantity * price) FROM customer),
        2
    ) AS revenue_percentage,

    ROUND(
        SUM(quantity * price) / COUNT(*),
        2
    ) AS average_transaction_value

FROM customer

GROUP BY shopping_mall

ORDER BY total_revenue DESC;
