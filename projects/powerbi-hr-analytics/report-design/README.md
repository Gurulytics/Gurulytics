# Report Design & QA

## Page 1 — Workforce & Attrition Overview

- KPI cards: Employee Count, Attrition Count, Attrition Rate %, Average Age, Average Monthly Income
- Attrition by Department and Job Role
- Attrition by Age Group and Salary Slab
- Attrition by Education Field
- Slicers: Department, Gender, Job Role, Age Group, OverTime

## Page 2 — Attrition Drivers & Employee Experience

- Attrition rate by overtime status
- Attrition rate by job satisfaction and environment satisfaction
- Attrition by work-life balance
- Years at company and years in current role
- Years since last promotion
- Job role / department matrix with employee count, attrition count and attrition rate

## Quality checks

- Employee count is DISTINCTCOUNT(EmpID).
- Attrition count filters Attrition = "Yes".
- Attrition rate is attrition count / employee count in the current filter context.
- Average age, income and tenure use AVERAGE, not SUM.
- Rates are formatted as percentages.
- Always show group size alongside attrition rates.
- Validate all totals against the CSV and test each slicer.
- Avoid causal language: the dataset supports descriptive comparisons, not causal conclusions.
- Do not expose employee-level details in public screenshots.
