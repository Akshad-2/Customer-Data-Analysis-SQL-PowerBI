# DAX Measures Reference

The following measures are used in the Power BI report. They assume the imported table is named `customer` and has the field names shown below.

## Core KPI measures

### Total Revenue

```dax
Total Revenue =
SUMX(
    customer,
    customer[quantity] * customer[price]
)
```

### Total Transactions

```dax
Total Transactions =
COUNTROWS(customer)
```

### Total Products Sold

```dax
Total Products Sold =
SUM(customer[quantity])
```

### Total Customers

```dax
Total Customers =
DISTINCTCOUNT(customer[customer_id])
```

### Average Transaction Value

```dax
Average Transaction Value =
DIVIDE(
    [Total Revenue],
    [Total Transactions],
    0
)
```

### Average Unit Price

```dax
Average Unit Price =
AVERAGE(customer[price])
```

## Payment KPI measures

### Cash Transactions

```dax
Cash Transactions =
CALCULATE(
    [Total Transactions],
    customer[payment_method] = "Cash"
)
```

### Credit Card Transactions

```dax
Credit Card Transactions =
CALCULATE(
    [Total Transactions],
    customer[payment_method] = "Credit Card"
)
```

### Debit Card Transactions

```dax
Debit Card Transactions =
CALCULATE(
    [Total Transactions],
    customer[payment_method] = "Debit Card"
)
```

## Distinct-count measures

### Total Shopping Malls

```dax
Total Shopping Malls =
DISTINCTCOUNT(customer[shopping_mall])
```

### Total Categories

```dax
Total Categories =
DISTINCTCOUNT(customer[category])
```

## Age calculated columns

These are calculated columns, not measures. Create them using **Table tools / Modeling → New column**.

### Age Group

```dax
Age Group =
SWITCH(
    TRUE(),
    customer[age] < 18, "Under 18",
    customer[age] <= 25, "18-25",
    customer[age] <= 35, "26-35",
    customer[age] <= 45, "36-45",
    customer[age] <= 55, "46-55",
    customer[age] <= 65, "56-65",
    "66+"
)
```

### Age Group Sort

```dax
Age Group Sort =
SWITCH(
    TRUE(),
    customer[age] < 18, 1,
    customer[age] <= 25, 2,
    customer[age] <= 35, 3,
    customer[age] <= 45, 4,
    customer[age] <= 55, 5,
    customer[age] <= 65, 6,
    7
)
```

Select `Age Group`, choose **Column tools → Sort by column → Age Group Sort**. Hide `Age Group Sort` from report view after sorting. Both columns must refer directly to `customer[age]` to avoid circular dependencies.

## Reference values for the unfiltered report

| Measure | Expected value |
|---|---:|
| Total Revenue | 251,505,794.25 TL |
| Total Transactions | 99,457 |
| Total Products Sold | 298,712 |
| Total Customers | 99,457 |
| Average Transaction Value | 2,528.79 TL |
| Average Unit Price | 689.26 TL |
| Cash Transactions | 44,447 |
| Credit Card Transactions | 34,931 |
| Debit Card Transactions | 20,079 |
| Total Shopping Malls | 10 |
| Total Categories | 8 |

The values above are dataset-wide reference totals. Slicers and filters will change measure results dynamically.
