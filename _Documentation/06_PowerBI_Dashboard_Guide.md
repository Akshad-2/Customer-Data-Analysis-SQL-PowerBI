# Power BI Dashboard Guide

The Power BI report contains two pages and uses the imported `customer` table.

## Page 1 — Customer & Sales Overview

### KPI cards

- Total Revenue (TL)
- Total Transactions
- Products Sold
- Unique Customers
- Average Transaction Value (TL)

### Visuals

- Gender-wise shopping distribution (donut chart)
- Shopping distribution by age group (column chart)
- Revenue by product category (bar chart)
- Products sold by category (column chart)

### Slicers

- Gender
- Age Group
- Invoice Date (date range)

## Page 2 — Payment & Mall Analysis

### KPI cards

- Cash Transactions
- Credit Card Transactions
- Debit Card Transactions
- Total Shopping Malls
- Product Categories
- Average Unit Price (TL)

### Visuals

- Payment method distribution (donut chart)
- Payment preferences by gender (100% stacked column chart)
- Payment preferences by age group (100% stacked bar chart)
- Revenue by shopping mall (bar chart)
- Average transaction value by mall (bar chart)

### Slicers

- Gender
- Age Group
- Invoice Date (date range)

If slicers are synchronised between pages, a selection on one page can filter the other page as well. Test this behaviour and confirm that clearing the slicers returns the report to the dataset-wide reference totals.

## Visual design

The report uses a light canvas and a vivid multi-colour palette. Keep category and payment colours consistent across pages so the same category or payment method is represented by the same colour everywhere. Use clear titles, readable labels and adequate spacing. Bright colours should be used for data marks and accents rather than large blocks of low-contrast text.

## Validation checklist

Before publishing or presenting the report:

1. Confirm the unfiltered revenue is 251,505,794.25 TL.
2. Confirm transactions are 99,457 and products sold are 298,712.
3. Confirm the gender, age and category visuals reconcile with the SQL results.
4. Confirm the payment distribution is 44.69% Cash, 35.12% Credit Card and 20.19% Debit Card.
5. Confirm Mall of Istanbul is the highest-revenue mall in the supplied data.
6. Test each slicer and clear all filters afterwards.
7. Check that the date slicer uses the converted Date column, not the original text field.

## Screenshot files

Suggested screenshot names in `05_Charts/`:

- `Dashboard_Page_1.png`
- `Dashboard_Page_2.png`
- `Gender_Analysis.png`
- `Age_Analysis.png`
- `Category_Analysis.png`
- `Payment_Analysis.png`
- `Shopping_Mall_Analysis.png`

The images are maintained in the charts folder to avoid duplicating large screenshots inside this documentation folder.
