USE project_customer_segmentation;
SELECT

    COUNT(*) AS total_records,

    SUM(
        CASE WHEN invoice_no IS NULL
        OR TRIM(invoice_no) = ''
        THEN 1 ELSE 0 END
    ) AS blank_invoice_no,

    SUM(
        CASE WHEN customer_id IS NULL
        OR TRIM(customer_id) = ''
        THEN 1 ELSE 0 END
    ) AS blank_customer_id,

    SUM(
        CASE WHEN gender IS NULL
        OR TRIM(gender) = ''
        THEN 1 ELSE 0 END
    ) AS blank_gender,

    SUM(
        CASE WHEN category IS NULL
        OR TRIM(category) = ''
        THEN 1 ELSE 0 END
    ) AS blank_category,

    SUM(
        CASE WHEN age IS NULL
        THEN 1 ELSE 0 END
    ) AS missing_age,

    SUM(
        CASE WHEN quantity IS NULL
        THEN 1 ELSE 0 END
    ) AS missing_quantity,

    SUM(
        CASE WHEN price IS NULL
        THEN 1 ELSE 0 END
    ) AS missing_price,

    SUM(
        CASE WHEN payment_method IS NULL
        OR TRIM(payment_method) = ''
        THEN 1 ELSE 0 END
    ) AS blank_payment_method,

    SUM(
        CASE WHEN invoice_date IS NULL
        OR TRIM(invoice_date) = ''
        THEN 1 ELSE 0 END
    ) AS blank_invoice_date,

    SUM(
        CASE WHEN shopping_mall IS NULL
        OR TRIM(shopping_mall) = ''
        THEN 1 ELSE 0 END
    ) AS blank_shopping_mall

FROM customer;

SELECT
    invoice_no,
    COUNT(*) AS duplicate_count

FROM customer

GROUP BY invoice_no

HAVING COUNT(*) > 1;

SELECT
    COUNT(*) AS duplicate_invoice_numbers

FROM
(
    SELECT invoice_no

    FROM customer

    GROUP BY invoice_no

    HAVING COUNT(*) > 1

) AS duplicate_records;

SELECT

    COUNT(*) AS total_records,

    SUM(
        CASE WHEN age <= 0
        THEN 1 ELSE 0 END
    ) AS invalid_age,

    SUM(
        CASE WHEN age > 100
        THEN 1 ELSE 0 END
    ) AS age_above_100

FROM customer;

SELECT

    COUNT(*) AS total_records,

    SUM(
        CASE WHEN quantity <= 0
        THEN 1 ELSE 0 END
    ) AS invalid_quantity,

    SUM(
        CASE WHEN price <= 0
        THEN 1 ELSE 0 END
    ) AS invalid_price

FROM customer;

SELECT DISTINCT gender
FROM customer;

SELECT DISTINCT category
FROM customer;

SELECT DISTINCT payment_method
FROM customer;

SELECT

    SUM(
        CASE
            WHEN TRIM(gender) NOT IN ('Male', 'Female')
            THEN 1 ELSE 0
        END
    ) AS invalid_gender,

    SUM(
        CASE
            WHEN TRIM(payment_method)
            NOT IN ('Cash', 'Credit Card', 'Debit Card')
            THEN 1 ELSE 0
        END
    ) AS invalid_payment_method,

    SUM(
        CASE
            WHEN TRIM(category) NOT IN (
                'Books',
                'Clothing',
                'Cosmetics',
                'Food & Beverage',
                'Shoes',
                'Souvenir',
                'Technology',
                'Toys'
            )
            THEN 1 ELSE 0
        END
    ) AS invalid_category

FROM customer;

SELECT

    COUNT(*) AS total_records,

    SUM(
        CASE
            WHEN invoice_date IS NULL
              OR TRIM(invoice_date) = ''
              OR STR_TO_DATE(
                    TRIM(invoice_date),
                    '%d-%m-%Y'
                 ) IS NULL
              OR DATE_FORMAT(
                    STR_TO_DATE(
                        TRIM(invoice_date),
                        '%d-%m-%Y'
                    ),
                    '%d-%m-%Y'
                 ) <> TRIM(invoice_date)

            THEN 1
            ELSE 0
        END
    ) AS invalid_dates

FROM customer;

SELECT
    invoice_no,
    invoice_date

FROM customer

WHERE
    invoice_date IS NULL

    OR TRIM(invoice_date) = ''

    OR STR_TO_DATE(
        TRIM(invoice_date),
        '%d-%m-%Y'
    ) IS NULL

    OR DATE_FORMAT(
        STR_TO_DATE(
            TRIM(invoice_date),
            '%d-%m-%Y'
        ),
        '%d-%m-%Y'
    ) <> TRIM(invoice_date);
    
    SELECT

    COUNT(*) AS total_records,

    COUNT(DISTINCT customer_id) AS unique_customers,

    COUNT(*) - COUNT(DISTINCT customer_id)
        AS repeated_customer_records

FROM customer;

SELECT

    COUNT(*) AS total_records,

    COUNT(DISTINCT customer_id) AS unique_customers,

    SUM(age <= 0) AS invalid_age,

    SUM(age > 100) AS age_above_100,

    SUM(quantity <= 0) AS invalid_quantity,

    SUM(price <= 0) AS invalid_price,

    SUM(
        TRIM(invoice_no) = ''
    ) AS blank_invoice,

    SUM(
        TRIM(customer_id) = ''
    ) AS blank_customer_id,

    SUM(
        TRIM(gender) NOT IN ('Male', 'Female')
    ) AS invalid_gender,

    SUM(
        TRIM(category) = ''
    ) AS blank_category,

    SUM(
        TRIM(payment_method) NOT IN (
            'Cash', 'Credit Card', 'Debit Card'
        )
    ) AS invalid_payment_method,

    SUM(
        TRIM(shopping_mall) = ''
    ) AS blank_shopping_mall,

    SUM(
        CASE
            WHEN invoice_date IS NULL
              OR TRIM(invoice_date) = ''
              OR STR_TO_DATE(
                    TRIM(invoice_date),
                    '%d-%m-%Y'
                 ) IS NULL
              OR DATE_FORMAT(
                    STR_TO_DATE(
                        TRIM(invoice_date),
                        '%d-%m-%Y'
                    ),
                    '%d-%m-%Y'
                 ) <> TRIM(invoice_date)
            THEN 1
            ELSE 0
        END
    ) AS invalid_dates,

    (
        SELECT COUNT(*)
        FROM (
            SELECT invoice_no
            FROM customer
            GROUP BY invoice_no
            HAVING COUNT(*) > 1
        ) AS d
    ) AS duplicate_invoices

FROM customer;

