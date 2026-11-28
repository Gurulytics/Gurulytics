# Initial Dataset Findings

These figures were calculated from the uploaded CSV before applying any Power BI report filters.

## Dataset scale

- 5,901 rows
- 3,003 distinct orders
- 773 distinct customers
- Date coverage: 1 Jan 2019–31 Dec 2020
- Total sales: 1,565,804.32
- Total profit: 175,262.11
- Total quantity: 22,317

## Category performance

| Category | Sales | Profit |
|---|---:|---:|
| Office Supplies | 643,707.69 | 74,797.25 |
| Technology | 470,587.99 | 90,458.25 |
| Furniture | 451,508.65 | 10,006.61 |

Technology generates the highest profit despite not having the highest sales. Furniture has substantial sales but comparatively low profit, making it a useful area for margin and discount analysis.

## Profitability diagnostic

There are 1,098 rows with negative profit. This should be investigated at product, sub-category, geography and (if available) discount level. A negative-profit row is not necessarily an erroneous record.

## Segment sales

| Segment | Sales |
|---|---:|
| Consumer | 753,002.13 |
| Corporate | 509,743.13 |
| Home Office | 303,059.07 |

## Validation notes

- Reconcile all totals with Power BI after refresh.
- Check whether Returns is a binary row-level flag or an order-level attribute before defining a return rate.
- Validate date parsing and the Order Date relationship to the Date table.
- Confirm the geographic field category before interpreting the map.
- Do not infer causation from descriptive comparisons.
