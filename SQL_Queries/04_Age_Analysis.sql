USE project_customer_segmentation;
SELECT
    age_group,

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

FROM
(
    SELECT
        customer_id,
        quantity,
        price,

        CASE
            WHEN age < 18 THEN 'Under 18'
            WHEN age BETWEEN 18 AND 25 THEN '18-25'
            WHEN age BETWEEN 26 AND 35 THEN '26-35'
            WHEN age BETWEEN 36 AND 45 THEN '36-45'
            WHEN age BETWEEN 46 AND 55 THEN '46-55'
            WHEN age BETWEEN 56 AND 65 THEN '56-65'
            ELSE '66+'
        END AS age_group,

        CASE
            WHEN age < 18 THEN 1
            WHEN age BETWEEN 18 AND 25 THEN 2
            WHEN age BETWEEN 26 AND 35 THEN 3
            WHEN age BETWEEN 36 AND 45 THEN 4
            WHEN age BETWEEN 46 AND 55 THEN 5
            WHEN age BETWEEN 56 AND 65 THEN 6
            ELSE 7
        END AS age_sort

    FROM customer

) AS age_analysis

GROUP BY age_group, age_sort

ORDER BY age_sort;
