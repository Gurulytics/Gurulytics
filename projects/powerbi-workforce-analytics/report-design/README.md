# Report design and validation

## Page 1 — Executive overview

**Purpose:** Give leaders a concise view of workforce size and movement.

Suggested KPI cards:
- Closing Headcount
- Joiners
- Exits
- Net Movement
- Attrition %

Suggested visuals:
- Monthly closing headcount trend (line)
- Joiners vs exits by month (clustered columns)
- Headcount by department (bar)
- Headcount by country (bar or map, if geography is appropriate)

## Page 2 — Workforce composition

Suggested visuals:
- Active headcount by department
- Active headcount by country
- Gender distribution
- Employment type distribution
- Job level distribution

All composition measures should use the selected as-of date, not current employee status only.

## Page 3 — Tenure & retention

Suggested visuals:
- Active headcount by tenure band as of selected date
- Average tenure
- Attrition trend by month
- Exits by department and country

Use a disconnected Tenure Bands table as documented in `dax/Measures.dax`.

## Slicers

- Reporting date (DimDate[Date] or a month-end field)
- Department
- Country
- Employment type
- Gender

## Validation checklist

1. Select a date before an employee's HireDate: that employee must not count.
2. Select a date before an employee's TerminationDate: that employee remains active.
3. Select the TerminationDate itself: that employee is inactive under this project's convention.
4. Select a date after termination: that employee remains inactive.
5. Check opening headcount + joiners - exits = closing headcount for complete contiguous periods.
6. Confirm department and country totals reconcile to overall active headcount.
7. Check that tenure bands sum to active headcount when the band selection is not filtered.

## Design guidance

Use a restrained executive layout: neutral background, one primary accent, consistent KPI formatting, clear date context and informative tooltips. Avoid unnecessary gauges and decorative visuals. Label the selected reporting date prominently.
