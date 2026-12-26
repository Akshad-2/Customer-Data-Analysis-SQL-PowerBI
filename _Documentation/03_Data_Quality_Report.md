# Data Quality Report

## Scope

Validation was performed on the supplied `customer` table containing **99,457 records** and 10 fields. The checks were implemented in MySQL and the CSV was also inspected during Power BI preparation.

## Verified results

| Check | Outcome |
|---|---:|
| Total records | 99,457 |
| Distinct invoice numbers | 99,457 |
| Distinct customer IDs | 99,457 |
| Blank / missing key text fields checked | 0 reported |
| Missing numeric values checked | 0 reported |
| Duplicate invoice numbers | 0 |
| Age values less than or equal to 0 | 0 |
| Age values above 100 | 0 |
| Quantity values less than or equal to 0 | 0 |
| Price values less than or equal to 0 | 0 |
| Invalid / unparseable invoice dates | 0 |
| Unexpected gender values | 0 |
| Unexpected payment-method values | 0 |
| Unexpected product-category values | 0 |

The observed age range is **18–69**. The observed invoice-date range is **1 January 2021 to 8 March 2023**.

## Interpretation

No issues were detected by the checks listed above. Each `customer_id` occurs once in this supplied extract; this is an observed property of this dataset, not a general assumption about customer transaction tables.

The MySQL `invoice_date` field is text (`VARCHAR`) in `DD-MM-YYYY` format. For Power BI analysis it was converted to a Date type using day-first locale settings. A correctly parsed date may display differently depending on regional display settings; for example, a date displayed as `6/18/2021` represents 18 June 2021 in a month/day/year display.

## Data handling

No source records were intentionally deleted or changed as part of the SQL quality checks. For Power BI, type conversions should be checked across the entire dataset, not only the preview sample. If a conversion error occurs, inspect the original value and Applied Steps rather than replacing errors with zero or silently removing rows.

## Limitations

These checks do not prove that every business value is semantically correct. For example, a positive price can still be incorrect relative to a product catalogue, and a valid age can still be inaccurate. No external product catalogue, customer master or mall reference data was provided for cross-validation.
