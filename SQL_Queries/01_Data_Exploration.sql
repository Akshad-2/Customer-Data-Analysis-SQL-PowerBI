USE project_customer_segmentation;
SHOW TABLES;
DESCRIBE customer;
SELECT
    COUNT(*) AS total_records
FROM customer;
SELECT *
FROM customer
LIMIT 10;
SELECT
    gender,
    COUNT(*) AS total_records
FROM customer
GROUP BY gender
ORDER BY total_records DESC;
SELECT
    category,
    COUNT(*) AS total_records
FROM customer
GROUP BY category
ORDER BY total_records DESC;
SELECT
    payment_method,
    COUNT(*) AS total_records
FROM customer
GROUP BY payment_method
ORDER BY total_records DESC;
SELECT
    shopping_mall,
    COUNT(*) AS total_records
FROM customer
GROUP BY shopping_mall
ORDER BY total_records DESC;
SELECT
    MIN(age) AS minimum_age,
    MAX(age) AS maximum_age,

    MIN(quantity) AS minimum_quantity,
    MAX(quantity) AS maximum_quantity,

    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price,

    ROUND(AVG(age), 2) AS average_age,
    ROUND(AVG(price), 2) AS average_unit_price

FROM customer;
SELECT

    MIN(
        STR_TO_DATE(invoice_date, '%d-%m-%Y')
    ) AS earliest_invoice_date,

    MAX(
        STR_TO_DATE(invoice_date, '%d-%m-%Y')
    ) AS latest_invoice_date,

    COUNT(*) AS total_records

FROM customer;
SELECT

    COUNT(*) AS total_transactions,

    SUM(quantity) AS total_products_sold,

    ROUND(
        SUM(quantity * price),
        2
    ) AS total_revenue

FROM customer;
