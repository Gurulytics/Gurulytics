# Report Design & QA

## Page 1 — Executive Sales Overview

- KPI cards: Total Sales, Total Profit, Profit Margin %, Total Orders, Total Customers
- Monthly sales and profit trend
- Sales and profit by category/sub-category
- Sales by customer segment and ship mode
- State-level sales/profit map
- Slicers: Order Date, Region, Segment, Category

## Page 2 — Profitability & Product Performance

- Profit margin by category and sub-category
- Top and bottom products by profit
- Loss-making product table with sales, profit and margin
- Sales/profit by state and region
- Customer contribution and average order value
- Drill-through to product/customer detail where useful

## Quality checks

- KPI totals reconcile to the source CSV.
- Orders use DISTINCTCOUNT(Order ID), not row count.
- Customers use DISTINCTCOUNT(Customer ID).
- Profit Margin is Total Profit divided by Total Sales.
- Date comparisons use a continuous Date table.
- Return Rate definition is verified against the source meaning.
- Visual titles, units, number formats and sort orders are consistent.
- Negative profit is highlighted without implying data errors.
