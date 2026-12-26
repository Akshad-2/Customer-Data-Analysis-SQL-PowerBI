# Project Methodology

## 1. Objective

The project explores customer shopping behaviour and sales performance across shopping malls in Istanbul. It uses MySQL for data exploration and analysis and Microsoft Power BI for interactive reporting.

## 2. Tools

- MySQL / MySQL Workbench — source-table inspection, SQL exploration, validation and aggregation.
- CSV — transfer of the source table into Power BI.
- Power Query — data-type preparation, including day-first date conversion.
- Power BI Desktop — DAX calculations, report visuals, slicers and dashboard pages.
- Microsoft Word and PowerPoint — written analysis and presentation deliverables.

## 3. Workflow

1. Connect to the authorised MySQL database and inspect the `customer` table.
2. Explore table structure, record count, sample rows, categories, payment methods, malls, numeric ranges and invoice-date range.
3. Run data-quality checks for nulls / blanks, duplicate invoice numbers, invalid numeric values, unexpected category values and date parsing.
4. Analyse gender, age groups, product categories, payment methods and shopping malls using SQL.
5. Export the source table to CSV for Power BI, subject to the data owner's handling and sharing rules.
6. Import the CSV into Power BI and set appropriate data types. Convert `invoice_date` from `DD-MM-YYYY` text using a day-first locale.
7. Create DAX measures for revenue, transactions, quantity, customers and average values.
8. Create age-band calculated columns and sort them using a numeric sort column.
9. Build two report pages: Customer & Sales Overview, and Payment & Mall Analysis.
10. Review report totals against the SQL results and document business findings.

## 4. Revenue and KPI definitions

- Row revenue = `quantity * price`.
- Total Revenue = sum of row revenue.
- Total Transactions = number of transaction rows (`COUNTROWS`), consistent with the supplied table's one-row-per-invoice structure.
- Total Products Sold = sum of `quantity`.
- Total Customers = distinct count of `customer_id`.
- Average Transaction Value = Total Revenue / Total Transactions.
- Average Unit Price = arithmetic mean of `price` across rows.

## 5. Age-band approach

The analysis uses the following age groups:

- Under 18
- 18–25
- 26–35
- 36–45
- 46–55
- 56–65
- 66+

The observed dataset has a minimum age of 18, so the Under 18 band has no records. The sort order is stored separately as a numeric helper column to ensure the bands display chronologically in Power BI.

## 6. Interpretation notes

The results are descriptive summaries of the supplied dataset. They identify differences in transaction volume and revenue but do not, by themselves, establish causation. Statements about a statistical relationship between categorical variables require a formal test such as a chi-square test; visual percentage comparisons alone should not be described as proof of association.

Revenue is not profit. Recommendations about inventory or marketing should also consider margin, costs, stock availability and campaign outcomes, which are not supplied in this dataset.
