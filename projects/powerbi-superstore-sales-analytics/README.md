# Superstore Sales & Profitability Analytics

An interactive Power BI case study built from an existing Superstore dashboard and its accompanying sales dataset. The project explores commercial performance across products, customers, regions, shipping modes and time.

## Business objective

Help business stakeholders understand where sales are generated, which product categories contribute to profit, how performance changes over time, and where commercial performance needs attention.

## Dataset profile

The supplied CSV contains **5,901 order-line records**, covering **1 January 2019 to 31 December 2020**, with **3,003 distinct orders** and **773 customers**.

Key fields include order and shipping dates, customer segment, geography, product category and sub-category, sales, quantity, profit, returns and payment mode.

> The dataset is a portfolio/sample dataset. Confirm its redistribution licence before committing the raw CSV publicly. The PBIX file is not stored in this repository at present.

## Existing dashboard

The supplied PBIX contains two report pages. Page 1 has 13 visuals covering:

- KPI cards for Sales, Profit and Quantity
- Sales by Category and Sub-Category
- Sales by Shipping Mode
- Monthly Sales and Profit trends
- Geographic sales and profit by State
- Sales by Customer Segment and Payment Mode
- Region slicer

Page 2 is currently blank and is an opportunity for a dedicated profitability / product-performance analysis page.

## Initial dataset findings

Calculated directly from the supplied CSV:

| Metric | Result |
|---|---:|
| Sales | 1,565,804.32 |
| Profit | 175,262.11 |
| Quantity | 22,317 |
| Orders | 3,003 |
| Customers | 773 |
| Records with negative profit | 1,098 |

Category-level summary:

| Category | Sales | Profit |
|---|---:|---:|
| Office Supplies | 643,707.69 | 74,797.25 |
| Technology | 470,587.99 | 90,458.25 |
| Furniture | 451,508.65 | 10,006.61 |

These are dataset-level totals, not claims about a live business. Validate the figures in Power BI after applying any filters or data transformations.

## Recommended improvements

1. Replace implicit aggregations with explicit measures for Sales, Profit, Quantity, Orders, Customers and Profit Margin.
2. Add a proper Date table and use it for all time-based analysis.
3. Add Profit Margin, Average Order Value, Sales YoY %, Profit YoY % and Return Rate measures.
4. Investigate the 1,098 negative-profit rows by product, sub-category, state and discount if discount data is available.
5. Use the currently blank second page for profitability diagnostics and product/customer contribution.
6. Add drill-through from category to sub-category/product and tooltips with sales, profit and margin.
7. Check the map's geographic categorization and ensure state-level results are interpreted correctly.

## Core measures

See [DAX measures](dax/Measures.dax) for a starter measure set. Confirm table and column names against the model before pasting.

## Suggested report structure

### Page 1 — Executive Sales Overview
Sales, Profit, Quantity, Orders, Customers, monthly trends, category mix, segment and region filters.

### Page 2 — Profitability & Product Performance
Profit margin by category/sub-category, loss-making products, state-level profit, shipping performance and customer contribution.

## Repository contents

- `dax/Measures.dax` — explicit KPI and time-intelligence measure templates
- `analysis/initial-findings.md` — dataset observations and validation notes
- `report-design/README.md` — page design and QA checklist

## Reproducibility

1. Open the supplied PBIX in Power BI Desktop.
2. Confirm the source path for the Superstore CSV and update it if needed.
3. Verify data types for Order Date, Ship Date, Sales, Profit and Quantity.
4. Add/validate the Date table and measures.
5. Reconcile the KPI totals above before publishing screenshots.

## Skills demonstrated

Power BI · DAX · Power Query · Data visualization · Sales analytics · Profitability analysis · KPI design · Business storytelling
