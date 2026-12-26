# Data Dictionary

## Dataset overview

The project analyses shopping transactions recorded at shopping malls in Istanbul, Türkiye. The supplied customer table contains **99,457 rows and 10 columns**. The dates observed in the supplied CSV range from **1 January 2021 to 8 March 2023**.

The SQL schema describes the original table columns as follows.

| Column | MySQL type | Meaning | Analytical use |
|---|---|---|---|
| `invoice_no` | `VARCHAR(7)` | Invoice / transaction identifier | Transaction counting and duplicate checks |
| `customer_id` | `VARCHAR(7)` | Customer identifier | Customer counting and customer-level grouping |
| `gender` | `VARCHAR(6)` | Customer gender | Gender distribution and comparisons |
| `age` | `INT` | Customer age in years | Age bands and age-based comparisons |
| `category` | `VARCHAR(15)` | Purchased product category | Category mix, volume and revenue |
| `quantity` | `INT` | Number of items in the transaction | Product-volume analysis |
| `price` | `DECIMAL(7,2)` | Unit price in Turkish Lira (TL) | Revenue and average unit price |
| `payment_method` | `VARCHAR(11)` | Payment method used | Cash, credit-card and debit-card analysis |
| `invoice_date` | `VARCHAR(16)` | Transaction date stored as text in MySQL | Date-range analysis; parsed to Date in Power Query |
| `shopping_mall` | `VARCHAR(17)` | Shopping mall where the transaction occurred | Mall performance comparison |

## Categorical values observed

- `gender`: Female, Male.
- `payment_method`: Cash, Credit Card, Debit Card.
- `category`: Books, Clothing, Cosmetics, Food & Beverage, Shoes, Souvenir, Technology, Toys.
- `shopping_mall`: 10 distinct mall names.

## Data types used in Power BI

| Column | Power BI data type |
|---|---|
| `invoice_no` | Text |
| `customer_id` | Text |
| `gender` | Text |
| `age` | Whole Number |
| `category` | Text |
| `quantity` | Whole Number |
| `price` | Decimal Number |
| `payment_method` | Text |
| `invoice_date` | Date |
| `shopping_mall` | Text |

`invoice_date` is supplied as `DD-MM-YYYY` text. It must be interpreted with a day-first locale (for example, English (United Kingdom)) when converting it to a Date type in Power Query.

## Important calculation definition

The `price` field is the **unit price**, not the transaction's total value. Transaction revenue is calculated as:

`revenue = quantity * price`

Total revenue is the sum of that row-level revenue across all transactions.
