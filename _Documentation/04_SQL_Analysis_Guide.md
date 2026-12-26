# SQL Analysis Guide

The SQL files are stored in `02_SQL_Queries/`. They are intended to be executed against the authorised `project_customer_segmentation` database and its `customer` table.

| File | Purpose | Main outputs |
|---|---|---|
| `01_Data_Exploration.sql` | Inspect schema, sample rows, row counts, category values, payment methods, malls, numeric ranges and date range | Dataset profile and initial distributions |
| `02_Data_Quality_Checks.sql` | Check blanks / nulls, duplicate invoices, numeric validity, categorical values, date validity and repeated customer IDs | Data-quality summary |
| `03_Gender_Analysis.sql` | Compare female and male transaction counts, products and revenue | Gender-level shopping and revenue shares |
| `04_Age_Analysis.sql` | Group customers into age bands and compare transaction counts, product quantity and revenue | Age-band performance |
| `05_Category_Analysis.sql` | Analyse overall category performance and compare category by gender and age | Category transactions, products, revenue and within-group shares |
| `06_Payment_Analysis.sql` | Analyse overall payment mix and compare payment method by gender, age and category | Payment transaction and revenue distributions |
| `07_Shopping_Mall_Analysis.sql` | Compare mall transactions, products, revenue share and average transaction value | Mall ranking and performance |

## Core SQL calculations

### Revenue

```sql
SUM(quantity * price) AS total_revenue
```

### Revenue share

```sql
SUM(quantity * price) * 100.0 /
(SELECT SUM(quantity * price) FROM customer)
```

### Transaction share within a subgroup

For comparisons such as payment preference within gender or age group, the denominator must be the transaction count for that same subgroup. This produces percentages that can be compared within each subgroup and should total approximately 100% across its categories (subject to rounding).

## Important interpretation distinctions

- Transaction count is not the same as product quantity. One transaction can include multiple items.
- Total revenue is not the same as average unit price.
- Average Transaction Value is total revenue divided by transaction count.
- Category shares in the overall category query use the full dataset as denominator; category-by-gender and category-by-age queries use subgroup denominators.
- Payment shares in the payment-by-gender, payment-by-age and payment-by-category queries are calculated within the relevant group.

## Execution notes

Run scripts against the intended database. Keep the source table unchanged. Do not add database hostnames, usernames, passwords or other connection secrets to the public repository.
