USE project_customer_segmentation;
SELECT
    payment_method,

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

GROUP BY payment_method

ORDER BY total_transactions DESC;

SELECT
    c.gender,

    c.payment_method,

    COUNT(*) AS total_transactions,

    COUNT(DISTINCT c.customer_id) AS unique_customers,

    SUM(c.quantity) AS total_products_sold,

    ROUND(
        SUM(c.quantity * c.price),
        2
    ) AS total_revenue,

    ROUND(
        COUNT(*) * 100.0 /
        (
            SELECT COUNT(*)
            FROM customer c2
            WHERE c2.gender = c.gender
        ),
        2
    ) AS gender_transaction_share,

    ROUND(
        SUM(c.quantity * c.price) * 100.0 /
        (
            SELECT SUM(c3.quantity * c3.price)
            FROM customer c3
            WHERE c3.gender = c.gender
        ),
        2
    ) AS gender_revenue_share

FROM customer c

GROUP BY
    c.gender,
    c.payment_method

ORDER BY
    c.gender,
    total_transactions DESC;
    
SELECT
    a.age_group,

    a.payment_method,

    COUNT(*) AS total_transactions,

    COUNT(DISTINCT a.customer_id) AS unique_customers,

    SUM(a.quantity) AS total_products_sold,

    ROUND(
        SUM(a.quantity * a.price),
        2
    ) AS total_revenue,

    ROUND(
        COUNT(*) * 100.0 / t.age_transactions,
        2
    ) AS age_transaction_share,

    ROUND(
        SUM(a.quantity * a.price) * 100.0 / t.age_revenue,
        2
    ) AS age_revenue_share

FROM
(
    SELECT
        customer_id,
        payment_method,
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

) AS a

JOIN
(
    SELECT
        CASE
            WHEN age < 18 THEN 'Under 18'
            WHEN age BETWEEN 18 AND 25 THEN '18-25'
            WHEN age BETWEEN 26 AND 35 THEN '26-35'
            WHEN age BETWEEN 36 AND 45 THEN '36-45'
            WHEN age BETWEEN 46 AND 55 THEN '46-55'
            WHEN age BETWEEN 56 AND 65 THEN '56-65'
            ELSE '66+'
        END AS age_group,

        COUNT(*) AS age_transactions,

        SUM(quantity * price) AS age_revenue

    FROM customer

    GROUP BY age_group

) AS t

ON a.age_group = t.age_group

GROUP BY
    a.age_group,
    a.age_sort,
    a.payment_method,
    t.age_transactions,
    t.age_revenue

ORDER BY
    a.age_sort,
    total_transactions DESC;

SELECT
    c.category,

    c.payment_method,

    COUNT(*) AS total_transactions,

    COUNT(DISTINCT c.customer_id) AS unique_customers,

    SUM(c.quantity) AS total_products_sold,

    ROUND(
        SUM(c.quantity * c.price),
        2
    ) AS total_revenue,

    ROUND(
        COUNT(*) * 100.0 /
        (
            SELECT COUNT(*)
            FROM customer c2
            WHERE c2.category = c.category
        ),
        2
    ) AS category_transaction_share,

    ROUND(
        SUM(c.quantity * c.price) * 100.0 /
        (
            SELECT SUM(c3.quantity * c3.price)
            FROM customer c3
            WHERE c3.category = c.category
        ),
        2
    ) AS category_revenue_share

FROM customer c

GROUP BY
    c.category,
    c.payment_method

ORDER BY
    c.category,
    total_transactions DESC;




