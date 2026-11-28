# HR Analytics & Employee Attrition Dashboard

A Power BI portfolio case study built from the supplied HR Analytics dashboard and employee attrition dataset. It explores workforce composition and employee attrition patterns across departments, age groups, job roles, salary bands, education and tenure.

## Business objective

Provide HR and business leaders with a clear view of workforce size and employee attrition, and help identify segments where attrition is comparatively higher.

## Dataset profile

The supplied CSV contains **1,480 employee records** and **38 columns**, including employee ID, age, department, job role, gender, education, salary, business travel, overtime, satisfaction ratings, years at company and attrition status.

The data contains 238 records with Attrition = Yes and 1,242 with Attrition = No. Overall attrition in this dataset is **16.08%**.

> This is a sample HR analytics dataset, not the user's employer data. Confirm the dataset's source and redistribution licence before publishing the raw CSV. Do not add real employee records or confidential HR information.

## Existing dashboard

The supplied PBIX has one report page with 15 visuals:

- Employee count, attrition count and attrition rate cards
- Age and monthly income cards
- Attrition by education field and age group
- Job satisfaction by job role
- Attrition by salary slab, job role, years at company and gender
- Department slicer

## Initial dataset findings

Calculated directly from the supplied CSV:

| Metric | Result |
|---|---:|
| Employees | 1,480 |
| Attrition cases | 238 |
| Overall attrition rate | 16.08% |
| Average age | 36.92 |
| Average monthly income | 6,504.99 |

Department-level attrition:

| Department | Employees | Attrition cases | Attrition rate |
|---|---:|---:|---:|
| Human Resources | 63 | 12 | 19.05% |
| Research & Development | 967 | 133 | 13.75% |
| Sales | 450 | 93 | 20.67% |

Attrition rate by overtime status:

| Overtime | Attrition rate |
|---|---:|
| No | 10.36% |
| Yes | 30.62% |

These are descriptive observations from this sample. They do not establish that overtime or department assignment causes attrition.

## Important dashboard QA observations

The current report's visual titles and aggregations should be checked carefully before publishing:

- The employee card currently uses a minimum aggregation of EmpID in the report definition. Replace it with a distinct employee count.
- The cards titled Average Age and Average Salary appear to use SUM aggregations in the report definition. Replace them with explicit AVERAGE measures.
- The YearsAtCompany card also appears to use SUM despite a count-style title. Reassess whether it should show average tenure or a different KPI.
- Confirm the attrition-rate measure uses attrition cases divided by employee count, not a sum of an unvalidated calculated column.
- Ensure percentages are formatted consistently and department/job-role comparisons use rates as well as counts.

## Recommended improvements

1. Replace implicit aggregations with explicit DAX measures.
2. Add KPI cards for total employees, attrition cases, attrition rate, average age and average tenure.
3. Add attrition rate by department and job role, not just attrition counts.
4. Add overtime, job satisfaction, work-life balance and years since promotion analysis.
5. Add drill-through to a role/department detail page, using aggregated views rather than exposing individual-level details.
6. Add clear caveats that this is observational sample data.

## Repository contents

- `dax/Measures.dax` — explicit workforce and attrition measure templates
- `analysis/initial-findings.md` — dataset observations and QA notes
- `report-design/README.md` — recommended report structure and validation checklist

## Reproducibility

1. Open the supplied HR PBIX in Power BI Desktop.
2. Confirm the source path for the HR CSV and update it if needed.
3. Check data types and ensure EmpID is treated as an identifier.
4. Add or verify the explicit measures in `dax/Measures.dax`.
5. Reconcile employee count, attrition count and attrition rate.
6. Test department and other slicers before publishing screenshots.

## Skills demonstrated

Power BI · DAX · HR analytics · Attrition analysis · KPI design · Data validation · Business storytelling
