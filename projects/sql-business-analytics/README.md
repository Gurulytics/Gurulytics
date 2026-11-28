# SQL Business Analytics

A reproducible SQL Server portfolio project using a small, fully synthetic e-commerce dataset. It demonstrates relational modelling, analytical SQL and business-focused reporting questions.

> **Data note:** All customers, products, orders and values in this project are fictional and created for demonstration. No employer or customer data is used.

## Business questions

1. What are total revenue, order count and average order value?
2. How does revenue trend by month?
3. Which product categories and products contribute the most revenue?
4. Who are the highest-value customers?
5. How many customers make repeat purchases?
6. What is the order-level ranking of products by revenue?

## Repository contents

| File | Purpose |
|---|---|
| `01_schema_and_seed.sql` | Creates the database tables and inserts synthetic sample data |
| `02_analysis_queries.sql` | KPI, trend, product, customer and repeat-purchase analysis |

## Data model

```text
Customers (1) ──────< Orders (1) ──────< OrderItems >────── (1) Products
```

- **Customers**: one row per customer
- **Products**: one row per product, including category and list price
- **Orders**: one row per order, linked to a customer
- **OrderItems**: order line items, with quantity and selling price at time of sale

## How to run

1. Open SQL Server Management Studio (SSMS) or Azure Data Studio.
2. Run `01_schema_and_seed.sql` in a development database where you have permission to create tables.
3. Run `02_analysis_queries.sql`.
4. Review each result set and adapt the date range or grouping dimensions.

The scripts use SQL Server T-SQL. The schema script creates tables in the current database; use a dedicated sandbox database rather than a production environment.

## Business logic

- **Revenue** = quantity × unit selling price, summed across order lines.
- **Average order value (AOV)** = total revenue ÷ distinct order count.
- **Repeat customer** = a customer with more than one order in the dataset.
- **Monthly revenue** is grouped by the first day of each order month.

The project intentionally keeps the model small so the SQL patterns are easy to inspect. A future iteration can add returns, discounts, shipping, inventory snapshots, calendar dimensions and data-quality checks.

## Skills demonstrated

SQL Server · T-SQL · Relational data modelling · Joins · Aggregations · CTEs · Window functions · Business KPI design
