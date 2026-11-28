# Power BI Workforce Analytics

An end-to-end Power BI portfolio case study for workforce reporting using a fully synthetic employee dataset. The project demonstrates dimensional modelling, DAX measures, historical headcount analysis and executive-focused HR metrics.

> **Data privacy:** Every employee record in this project is fictional. Do not add employer HR data, employee identifiers, compensation records or internal screenshots to this repository.

## Business objective

Create an executive workforce dashboard that helps leaders understand workforce size, movement, composition and attrition over time.

## Questions the report should answer

1. What is the active headcount at a selected reporting date?
2. How did headcount change month over month?
3. How many employees joined and exited during a selected period?
4. What is the workforce distribution by country, department and gender?
5. What is the employee tenure distribution as of the selected date?
6. What is the period attrition rate, and how does it trend over time?

## Repository contents

| File | Purpose |
|---|---|
| `data/employees_synthetic.csv` | Fictional employee-level source data |
| `model/README.md` | Recommended semantic model and relationships |
| `dax/Measures.dax` | Core headcount, movement, attrition and tenure measures |
| `power-query/DimDate.m` | Power Query M calendar table |
| `report-design/README.md` | Suggested report pages, visuals and validation checks |

## Model design

Use a simple star-schema approach:

- `DimDate`: continuous calendar table, marked as the date table
- `DimDepartment`: unique department values
- `DimCountry`: unique country values
- `Employees`: employee attributes and hire/termination dates

For historical headcount, use a disconnected or role-playing reporting date dimension. The measures in this project use the selected maximum date as the as-of date and evaluate employment intervals directly.

An employee is active on date D when:

`HireDate <= D` and (`TerminationDate` is blank or `TerminationDate > D`).

This convention treats the termination date as the employee's first inactive date. Keep this convention consistent across measures and documentation.

## Build steps

1. Import `data/employees_synthetic.csv` into Power BI Desktop.
2. Create the date table using `power-query/DimDate.m`.
3. Create department and country dimensions from distinct employee values.
4. Follow `model/README.md` for relationships and filter direction.
5. Add the DAX measures from `dax/Measures.dax`.
6. Build report pages following `report-design/README.md`.
7. Validate totals against the source rows and test several historical dates.

## Important limitations

- The dataset is deliberately small and synthetic; it is for demonstrating modelling and DAX patterns, not drawing real HR conclusions.
- The project includes DAX and report specifications, not a compiled Power BI `.pbix` file.
- Attrition-rate definitions vary by organization. This project uses exits during the selected period divided by average opening and closing headcount. Document any alternative definition if you adopt one.

## Skills demonstrated

Power BI · DAX · Power Query · Star schema · Time intelligence · Workforce analytics · KPI design · Data validation
